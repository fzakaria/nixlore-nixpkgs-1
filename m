From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup-hooks: init parallelRun and parallelMap
Date: Mon, 09 Jun 2025 14:42:17 +0000
Message-ID: <414284.c2956007012@nixpkgs.nixlore.dev>
In-Reply-To: <414284@nixpkgs.nixlore.dev>
References: <414284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414284#issuecomment-2956007012
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
breeze> /nix/store/cq0kx53m7qhq7dvk5s96fazjlqf1bg4j-parallel.sh: line 58:  2048 Killed                  { exec 3< "$lock"; exec 4> "$lock"; local job; while :; do
breeze>     read -r -n1 > /dev/null 0<&3; if ! IFS= read -r -d '' job; then
breeze>         printf 'x' 1>&4; break;
breeze>     fi; printf 'y' 1>&4; printf '%s\0' "$job";
breeze> done | "$@"; }
breeze> A parallel job failed with exit code 0 (check for errors above)
breeze> Failing Command:
breeze>   _wrapper _processFile
```
