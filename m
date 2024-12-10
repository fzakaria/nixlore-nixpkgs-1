From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Tue, 10 Dec 2024 08:54:26 +0000
Message-ID: <362844.c2530853452@nixpkgs.nixlore.dev>
In-Reply-To: <362844@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#issuecomment-2530853452
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems to be mis-labeling: https://github.com/NixOS/nixpkgs/actions/runs/12252092760
> 
> listed as `101-500` but should be `11-100`
> 
> ```json
> "labels": {
>     "darwin": "10.rebuild-darwin: 101-500",
>     "linux": "10.rebuild-linux: 101-500"
>   },
>   "rebuildCountByKernel": {
>     "darwin": 11,
>     "linux": 12
>   },
> ```

Indeed, the `rebuildCountByKernel` is fine, so it's a bug in the label assigning code...
