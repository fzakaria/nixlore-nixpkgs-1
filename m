From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Tue, 20 May 2025 13:44:48 +0000
Message-ID: <404891.rc2098016718@nixpkgs.nixlore.dev>
In-Reply-To: <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2098016718
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/opencloud.nix b/nixos/tests/opencloud.nix
> @@ -0,0 +1,253 @@
> [...]
> +  '';
> +in
> +
> +{
> +  name = "opencloud";
> +
> +  meta.maintainers = with lib.maintainers; [
> +    christoph-heiss

Ditto
