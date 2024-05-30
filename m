From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleBluez: init at 0.7.3, simpleDBus: init at 0.7.3, zmkBATx: init at 1.0.1
Date: Thu, 30 May 2024 14:41:29 +0000
Message-ID: <315844.rc1620855683@nixpkgs.nixlore.dev>
In-Reply-To: <315844.rc1620549483@nixpkgs.nixlore.dev>
References: <315844@nixpkgs.nixlore.dev> <315844.rc1620549483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315844#discussion_r1620855683
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmkBATx/package.nix b/pkgs/by-name/zm/zmkBATx/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +, simpleBluez
> +}:
> +let
> +  version = "1.0.1";
> +  pname = "zmkBATx";
> +  src = fetchFromGitHub {
> +    owner = "mh4x0f";
> +    repo = pname;

Never thought about this. Notice that now instead `src` depends on  `finalAttrs.version` but this shouldn't be a problem if I correctly understood what that link.
