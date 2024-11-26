From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Tue, 26 Nov 2024 17:52:35 +0000
Message-ID: <356831.c2501587648@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#issuecomment-2501587648
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I'll have a look at your version.

1. `mpm` can also install from an mounted iso rather than the downloaded sources. This would be useful to add.
2. I have an WIP version that I haven't pushed yet that handles other licensing situations more generally. `*.lic` files can be added using the `MLM_LICENSE_FILE` environment variable or put into the licenses directory.
3. Agree exposing other MATLAB binaries would be good.
