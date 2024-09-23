From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autotrash: move to pkgs/by-name and include manpage
Date: Mon, 23 Sep 2024 13:56:58 +0000
Message-ID: <343855.c2368349740@nixpkgs.nixlore.dev>
In-Reply-To: <343855@nixpkgs.nixlore.dev>
References: <343855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343855#issuecomment-2368349740
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably move it into `pkgs/by-name` rather than python-modules, since it provides a app, and is separate from python ecosystem, like you said earlier
> 
> Put it under `pkgs/by-name/au/autotrash/package.nix`, and remove the entry line from `pkgs/top-level/python-packages.nix`. You'll also need to prefix some elements with `python3.pkgs` (`buildPythonPackage`, `pytestCheckHook` and python packages passed in `build-system`)

Done. I used `python3Packages` instead of `python3.pkgs` (since this doesn't directly require python3), but lmk if I should change that as well.
