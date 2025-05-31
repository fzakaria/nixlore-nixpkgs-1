From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory: 0.3.4 -> v1.1.0
Date: Sat, 31 May 2025 02:41:15 +0000
Message-ID: <403778.rc2117088640@nixpkgs.nixlore.dev>
In-Reply-To: <403778.patch.d48a686443ea@nixpkgs.nixlore.dev>
References: <403778@nixpkgs.nixlore.dev> <403778.patch.d48a686443ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403778#discussion_r2117088640
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory/package.nix b/pkgs/by-name/or/ory/package.nix
> @@ -3,32 +3,38 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ory";
>      repo = "cli";
> -    tag = "v${version}";
> -    hash = "sha256-q7+Fpttgx62GbKxCCiEDlX//e/pNO24e7KhhBeGRDH0=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-+Su2FIuCb2vpPW/OCOTzqQOZPpY9gGRbwylSepLh2hk=";

you have to reset the hash every time you make a change to the fetcher inputs to test it
