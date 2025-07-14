From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobilizon: 5.1.4 -> 5.1.5
Date: Mon, 14 Jul 2025 11:08:55 +0000
Message-ID: <425039.rc2204606063@nixpkgs.nixlore.dev>
In-Reply-To: <425039.patch.b46d1b31715b@nixpkgs.nixlore.dev>
References: <425039@nixpkgs.nixlore.dev> <425039.patch.b46d1b31715b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425039#discussion_r2204606063
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/common.nix b/pkgs/servers/mobilizon/common.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "framagit.org";
>      owner = "kaihuri";
>      repo = pname;
>      tag = version;
> -    sha256 = "sha256-rtYb9wptP1wAaQrK60apjjSCqtfolXag6QgRYf6pwzQ=";
> +    sha256 = "sha256-nwEmW43GO0Ta7O7mUSJaEtm4hBfXInPqatBRdaWrhBU=";

optional: `hash` attribute is preferred 
https://nixos.org/manual/nixpkgs/unstable/#fetchfromgitlab
