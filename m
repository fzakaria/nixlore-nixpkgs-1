From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmsquic: init at 2.4.7
Date: Mon, 06 Jan 2025 16:39:21 +0000
Message-ID: <370390.rc1904378674@nixpkgs.nixlore.dev>
In-Reply-To: <370390.patch.55ec1eee1ec6@nixpkgs.nixlore.dev>
References: <370390@nixpkgs.nixlore.dev> <370390.patch.55ec1eee1ec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370390#discussion_r1904378674
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmsquic/package.nix b/pkgs/by-name/li/libmsquic/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "libmsquic";
> +  version = "2.4.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "msquic";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "WveyZ9rMevLTc5C4cgMFcnj0O6Hd+HcfU8ccD6VBgyU=";

Use the hash attribute with an SRI hash here.
