From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testlib: init at 0.9.41
Date: Thu, 29 Aug 2024 02:08:41 +0000
Message-ID: <338072.rc1735476463@nixpkgs.nixlore.dev>
In-Reply-To: <338072.rc1735468748@nixpkgs.nixlore.dev>
References: <338072@nixpkgs.nixlore.dev> <338072.rc1735468748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338072#discussion_r1735476463
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/testlib/package.nix b/pkgs/by-name/te/testlib/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/MikeMirzayanov/testlib/releases/download/${finalAttrs.version}/testlib.h";
> +    hash = "sha256-cPdMVw8rRdYwhq5uTEG7tcX/1EKMupkUu8A5bSm+ENg=";
> +  };
> +
> +  outputs = [
> +    "dev"
> +    "out"

without out. It fails to build.
