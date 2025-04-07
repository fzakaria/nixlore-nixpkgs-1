From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsdns: init at 1.2.1
Date: Mon, 07 Apr 2025 00:46:11 +0000
Message-ID: <396558.rc2030326980@nixpkgs.nixlore.dev>
In-Reply-To: <396558.rc2030319987@nixpkgs.nixlore.dev>
References: <396558@nixpkgs.nixlore.dev> <396558.rc2030319987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396558#discussion_r2030326980
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/letsdns/package.nix b/pkgs/by-name/le/letsdns/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  env = {
> +    UNITTEST_CONF = "tests/citest.conf";
> +  };
> +
> +  meta = {
> +    description = "Manage DANE TLSA records in DNS servers";
> +    homepage = "https://www.letsdns.de/";

Fixed.
