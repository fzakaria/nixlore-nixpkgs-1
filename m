From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Wed, 11 Jun 2025 01:27:07 +0000
Message-ID: <412880.rc2139002238@nixpkgs.nixlore.dev>
In-Reply-To: <412880.rc2138908351@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.rc2138908351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2139002238
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://crowdsec.net/";
> +    changelog = "https://github.com/${src.owner}/${src.repo}/releases/tag/${src.tag}";

Ahh whoops, that’s my bad.

Related-to:
- #299597
- #336454
- #410468
