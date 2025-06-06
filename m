From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Fri, 06 Jun 2025 17:18:56 +0000
Message-ID: <412880.rc2132576603@nixpkgs.nixlore.dev>
In-Reply-To: <412880.rc2131511030@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.rc2131511030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2132576603
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      CrowdSec Remediation Component written in golang for firewalls.
> +
> +      crowdsec-firewall-bouncer will fetch new and old decisions from a
> +      CrowdSec API and add them to a blocklist used by supported firewalls.
> +    '';
> +    license = licenses.mit;
> +    mainProgram = "cs-firewall-bouncer";
> +``1

hehe, happens :)
