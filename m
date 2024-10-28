From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.build-environment-info: init
Date: Mon, 28 Oct 2024 02:17:18 +0000
Message-ID: <351794.r2397791191@nixpkgs.nixlore.dev>
In-Reply-To: <351794@nixpkgs.nixlore.dev>
References: <351794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351794#pullrequestreview-2397791191
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
nb -A tests.build-environment-info
this derivation will be built:
  /nix/store/mp5ls9z44q0qzyjminr8fsfnqnkjw0bg-build-environment-info.drv
building '/nix/store/mp5ls9z44q0qzyjminr8fsfnqnkjw0bg-build-environment-info.drv'...
core file size              (blocks, -c) 0
data seg size               (kbytes, -d) unlimited
file size                   (blocks, -f) unlimited
max locked memory           (kbytes, -l) unlimited
max memory size             (kbytes, -m) unlimited
open files                          (-n) 1048576
pipe size                (512 bytes, -p) 1
stack size                  (kbytes, -s) 8176
cpu time                   (seconds, -t) unlimited
max user processes                  (-u) 1333
virtual memory              (kbytes, -v) unlimited
error: builder for '/nix/store/mp5ls9z44q0qzyjminr8fsfnqnkjw0bg-build-environment-info.drv' failed with exit code 1;

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
