From: "joshuajeschek" <joshuajeschek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Sat, 23 Nov 2024 20:50:32 +0000
Message-ID: <340196.c2495651130@nixpkgs.nixlore.dev>
In-Reply-To: <340196@nixpkgs.nixlore.dev>
References: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196#issuecomment-2495651130
X-GitHub-Login: joshuajeschek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, the error occured when trying to run `playwright-driver.browsers@1.47.0`. Running the chromium version that comes with that (`Chromium 130.0.6723.116`) results in the same error, and prepending it by `LIBVA_DRIVER_NAME="vdpau"` does not fix it.

On `Chromium 130.0.6723.58`, the error does not occur. I have to use the version from above, to stay consistent with the project I'm working on.
