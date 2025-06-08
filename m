From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kagiapi: init at 0.2.1-unstable-2025-04-18
Date: Sun, 08 Jun 2025 05:52:47 +0000
Message-ID: <414783.rc2134437810@nixpkgs.nixlore.dev>
In-Reply-To: <414783.rc2134105724@nixpkgs.nixlore.dev>
References: <414783@nixpkgs.nixlore.dev> <414783.rc2134105724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414783#discussion_r2134437810
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kagiapi/default.nix b/pkgs/development/python-modules/kagiapi/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "kagiapi"
> +  ];
> +
> +  meta = {
> +    description = "A Python package for Kagi Search API";

Thanks for the review! I'll remove that article there.
