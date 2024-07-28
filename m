From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soteria: init at 0.1.0
Date: Sun, 28 Jul 2024 16:25:04 +0000
Message-ID: <330682.rc1694278235@nixpkgs.nixlore.dev>
In-Reply-To: <330682.patch.a41fd020a691@nixpkgs.nixlore.dev>
References: <330682@nixpkgs.nixlore.dev> <330682.patch.a41fd020a691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330682#discussion_r1694278235
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soteria/package.nix b/pkgs/by-name/so/soteria/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  #  https://github.com/NixOS/nixpkgs/blob/9b5328b7f761a7bbdc0e332ac4cf076a3eedb89b/pkgs/development/libraries/polkit/default.nix#L142
> +  #  https://github.com/polkit-org/polkit/blob/d89c3604e2a86f4904566896c89e1e6b037a6f50/src/polkitagent/polkitagentsession.c#L599
> +  preBuild = ''
> +    export POLKIT_AGENT_HELPER_PATH="$(strings ${polkit.out}/lib/libpolkit-agent-1.so | grep "polkit-agent-helper-1")"
> +  '';
> +
> +  meta = {
> +    description = "A Polkit authentication agent written in GTK designed to be used with any desktop environment.";

```suggestion
    description = "Polkit authentication agent written in GTK designed to be used with any desktop environment";
```
