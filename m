From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Fri, 31 May 2024 22:24:44 +0000
Message-ID: <316248.rc1622995458@nixpkgs.nixlore.dev>
In-Reply-To: <316248.patch.f66cb82fef9d@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.patch.f66cb82fef9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1622995458
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -691,6 +691,7 @@ in {
>    outline = handleTest ./outline.nix {};
>    image-contents = handleTest ./image-contents.nix {};
>    openvscode-server = handleTest ./openvscode-server.nix {};
> +  open-webui = handleTest ./open-webui.nix {};

I would use `runTest` in place of `handleTest`.
