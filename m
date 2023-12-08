From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmpp-bridge: init at 0.6.0
Date: Fri, 08 Dec 2023 20:52:19 +0000
Message-ID: <268002.rc1421017237@nixpkgs.nixlore.dev>
In-Reply-To: <268002.patch.5b8f923cab93@nixpkgs.nixlore.dev>
References: <268002@nixpkgs.nixlore.dev> <268002.patch.5b8f923cab93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268002#discussion_r1421017237
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmpp-bridge/package.nix b/pkgs/by-name/xm/xmpp-bridge/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    install -D -m 0755 build/xmpp-bridge "$out/bin/xmpp-bridge"
> +    installManPage xmpp-bridge.1
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Connect command-line programs to XMPP ";

nit:

```suggestion
    description = "Connect command-line programs to XMPP";
```
