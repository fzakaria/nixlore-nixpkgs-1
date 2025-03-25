From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Tue, 25 Mar 2025 19:14:19 +0000
Message-ID: <385587.rc2012788324@nixpkgs.nixlore.dev>
In-Reply-To: <385587.patch.dfd82bf3e5b6@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.patch.dfd82bf3e5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r2012788324
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/strfry.nix b/nixos/modules/services/web-apps/strfry.nix
> @@ -0,0 +1,175 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} --config=${configFile} relay";
> +        User = "strfry";
> +        Group = "strfry";
> +        Restart = "on-failure";
> +        Type = "simple";

This is a default
```suggestion
```
