From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] yuki-iptv: init at 0.0.15
Date: Wed, 30 Oct 2024 22:35:57 +0000
Message-ID: <351691.rc1823532862@nixpkgs.nixlore.dev>
In-Reply-To: <351691.rc1820178099@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev> <351691.rc1820178099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691#discussion_r1823532862
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    gettext
> +    python3.pkgs.wrapPython
> +  ];
> +
> +  pythonPath = with python3.pkgs; [

@Aleksanaa can you offer guidance on what I have currently?

The main binary is a bash script that calls python. I can't seem to have it find it's python deps as is.
