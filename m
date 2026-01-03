From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Sat, 03 Jan 2026 03:17:51 +0000
Message-ID: <399463.rc2658680381@nixpkgs.nixlore.dev>
In-Reply-To: <399463@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2658680381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cmk-agent.nix b/nixos/modules/services/monitoring/cmk-agent.nix
> @@ -0,0 +1,67 @@
> [...]
> +    users.groups.cmk-agent = { };
> +
> +    # NOTE: the units still need to be enabled + installed
> +    systemd = {
> +      services = {
> +        # socket activated template
> +        "check-mk-agent@".enable = true;
> +        # main cmk-agent-ctl daemon service

```suggestion
        "check-mk-agent@".enable = true;
```
