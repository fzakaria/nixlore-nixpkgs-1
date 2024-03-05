From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olvid: init at 1.5.0
Date: Tue, 05 Mar 2024 15:05:32 +0000
Message-ID: <293350.rc1512987247@nixpkgs.nixlore.dev>
In-Reply-To: <293350.patch.bfd8cef28281@nixpkgs.nixlore.dev>
References: <293350@nixpkgs.nixlore.dev> <293350.patch.bfd8cef28281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293350#discussion_r1512987247
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      --add-flags "${lib.concatStringsSep " " jvmArgs} io.olvid.windows.messenger.start_up.Launcher"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.olvid.io";
> +    description = "Secure Messanger";

```suggestion
    description = "Secure Messenger";
```
