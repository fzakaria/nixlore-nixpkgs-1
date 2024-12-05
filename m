From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlline: init at 1.12
Date: Thu, 05 Dec 2024 08:16:22 +0000
Message-ID: <359236.rc1870872811@nixpkgs.nixlore.dev>
In-Reply-To: <359236.rc1870830905@nixpkgs.nixlore.dev>
References: <359236@nixpkgs.nixlore.dev> <359236.rc1870830905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359236#discussion_r1870872811
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlline/package.nix b/pkgs/by-name/sq/sqlline/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hash = "sha256-rUlGtMgTfhciQVif0KaUcuY28wh+PrHsKen8qODom24=";
> +  };
> +
> +  mvnHash = "sha256-Lalsseo6kwvaSXgXllE6y05qoeS+aqLx1N8JT4sQwqU=";
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    docbook_xml_dtd_42

Removed
