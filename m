From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-cli: No native build was found for platform=linux arch=x64 runtime=node abi=115 uv=1 libc=glibc node=20.18.3
Date: Tue, 18 Mar 2025 10:59:29 +0000
Message-ID: <390777.c2732707907@nixpkgs.nixlore.dev>
In-Reply-To: <390777@nixpkgs.nixlore.dev>
References: <390777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390777#issuecomment-2732707907
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I do usually if npm fails without `--ignore-scripts` is that I run with `--ignore-scripts` then remove/patch out the failing script, then run `npm rebuild` to run the scripts that were skipped previously

Also note: https://github.com/NixOS/nixpkgs/pull/376765 added `--ignore-scripts` to vaultwarden too. Is that also broken perhaps?
