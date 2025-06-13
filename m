From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Fri, 13 Jun 2025 12:18:12 +0000
Message-ID: <412880.rc2144973379@nixpkgs.nixlore.dev>
In-Reply-To: <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.patch.7895713afdbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2144973379
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +      crowdsec-firewall-bouncer will fetch new and old decisions from a
> +      CrowdSec API and add them to a blocklist used by supported firewalls.
> +    '';
> +    license = lib.licenses.mit;
> +    mainProgram = "cs-firewall-bouncer";
> +    maintainers = with lib.maintainers; [
> +      tornax

```suggestion
      tornax
      jk
```
