From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ATLauncher 3.4.38.2 -> 3.4.40.1 (Update fixes bug)
Date: Thu, 17 Jul 2025 21:09:44 +0000
Message-ID: <424680.rc2214317375@nixpkgs.nixlore.dev>
In-Reply-To: <424680.patch.1be3e5484684@nixpkgs.nixlore.dev>
References: <424680@nixpkgs.nixlore.dev> <424680.patch.1be3e5484684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424680#discussion_r2214317375
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/deps.json b/pkgs/by-name/at/atlauncher/deps.json
> @@ -3,8 +3,8 @@
>   "!version": 1,
>   "https://jitpack.io/com": {
>    "github/ATLauncher/gradle-macappbundle#build/d22f8cdb94": {
> -   "jar": "sha256-rBqYi12MUWdwuNbFSlYO0tREzcDpfXI3VRPVV/DRZ+c=",
> -   "module": "sha256-JlSHpEtQuOO3/qIdidXBZ21IjieA7PE2b0ui7aimdxc=",
> +   "jar": "sha256-XGbB0YmVOlFzeMMuiQBUfrVV0jGTBH85Wm21cf8dyYY=",

I'm getting a hash mismatch here when building your PR locally
```suggestion
   "jar": "sha256-jH3SXauqKfj/wonbe/jaMPsISthckyuc1ygUSdbsQpE=",
```
