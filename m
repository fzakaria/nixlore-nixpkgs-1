From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pyside6: Include missing wheels and scripts
Date: Sun, 31 Dec 2023 09:03:15 +0000
Message-ID: <277849.c1872881755@nixpkgs.nixlore.dev>
In-Reply-To: <277849@nixpkgs.nixlore.dev>
References: <277849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277849#issuecomment-1872881755
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build scripts: https://github.com/pyside/pyside-setup/blob/dev/build_scripts/__init__.py

I have also found that what `entry_points.txt` is pointing to `scripts.pyside_tool` when the file actually resides in [`sources.pyside_tool`](https://github.com/pyside/pyside-setup/blob/dev/sources/pyside-tools/pyside_tool.py)
