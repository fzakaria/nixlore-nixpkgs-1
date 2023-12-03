From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Sun, 03 Dec 2023 13:17:11 +0000
Message-ID: <271427.rc1413077841@nixpkgs.nixlore.dev>
In-Reply-To: <271427.r1761211230@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.r1761211230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1413077841
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/librenms-agent/default.nix b/pkgs/servers/monitoring/librenms-agent/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mkdir -p $out/bin
> +    install -m 0750 check_mk_agent $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Agent that provides data to LibreNMS";
> +    homepage = "https://github.com/librenms/librenms-agent";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```
