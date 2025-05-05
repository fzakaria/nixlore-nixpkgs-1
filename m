From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown: init at 0.1.1
Date: Mon, 05 May 2025 00:16:54 +0000
Message-ID: <404236.rc2072752980@nixpkgs.nixlore.dev>
In-Reply-To: <404236.patch.01fcdd664c89@nixpkgs.nixlore.dev>
References: <404236@nixpkgs.nixlore.dev> <404236.patch.01fcdd664c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404236#discussion_r2072752980
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/markitdown/magika.nix b/pkgs/tools/text/markitdown/magika.nix
> @@ -0,0 +1,45 @@
> [...]
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-490ixzk2Ywsc150PQS1tmlPcmbpeNwmxrFP1a8mY5jU=";
> +  };
> +
> +  nativeBuildInputs = with python.pkgs; [

remove with as there is only one element.
