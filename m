From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aporetic-bin: init at 1.1.0
Date: Fri, 11 Apr 2025 07:01:28 +0000
Message-ID: <397867.rc2038927295@nixpkgs.nixlore.dev>
In-Reply-To: <397867.rc2038858660@nixpkgs.nixlore.dev>
References: <397867@nixpkgs.nixlore.dev> <397867.rc2038858660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397867#discussion_r2038927295
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aporetic-bin/package.nix b/pkgs/by-name/ap/aporetic-bin/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/protesilaos/aporetic";
> +    description = ''
> +      Custom build of Iosevka with different style and metrics than the default. This is the successor to my "Iosevka Comfy" fonts.

Done, thanks for the reminder.
