From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Thu, 02 Jan 2025 13:35:10 +0000
Message-ID: <361006.c2567785217@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2567785217
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon this issue yesterday when updating my machine that runs paperless. It is an aarch64-linux machine and the build fails with `KeyError: 'getgrgid(): gid not found: 30000'` in the `path_check` test case (https://github.com/pSub/configs/actions/runs/12575376181/job/35050288279#step:10:2252). That is the only error on my machine. The latest hydra build (https://hydra.nixos.org/build/283307027/nixlog/1) has those "too many open files" problem, but not the "gid problem".
