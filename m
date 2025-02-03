From: "lfdominguez" <lfdominguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia open driver: build fails, missing pkg-config
Date: Mon, 03 Feb 2025 12:53:55 +0000
Message-ID: <378971.c2630878184@nixpkgs.nixlore.dev>
In-Reply-To: <378971@nixpkgs.nixlore.dev>
References: <378971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378971#issuecomment-2630878184
X-GitHub-Login: lfdominguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, but now is failing, the problem in runtime is another problem that must be fixed using other method, but the revert of the commit can't be the solution, because the fact is that the driver need the pkg-config program and is missing on dependencies
