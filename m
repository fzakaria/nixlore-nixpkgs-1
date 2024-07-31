From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Wed, 31 Jul 2024 10:05:25 +0000
Message-ID: <316248.rc1698254244@nixpkgs.nixlore.dev>
In-Reply-To: <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1698254244
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    inherit (nixosTests) open-webui;
> +  };
> +
> +  meta = {
> +    description = "Full-stack of open-webui. open-webui is a user-friendly WebUI for LLMs (Formerly Ollama WebUI)";

Doesn't fit the contributing guidelines. Please fix asap.
