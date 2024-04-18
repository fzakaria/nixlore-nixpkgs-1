From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] handheld-daemon-ui: init at 3.2.3
Date: Thu, 18 Apr 2024 14:07:50 +0000
Message-ID: <305027.rc1570840399@nixpkgs.nixlore.dev>
In-Reply-To: <305027.patch.fb63f605c5a1@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev> <305027.patch.fb63f605c5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027#discussion_r1570840399
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon-ui/package.nix b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    substitute ${extractedFiles}/hhd-ui.desktop \
> +      $out/share/applications/hhd-ui.desktop \
> +      --replace-fail "Exec=AppRun" "Exec=hhd-ui"
> +    cp ${extractedFiles}/usr/share/icons $out/share -r
> +  '';
> +
> +  meta = with lib; {
> +    description = "The main UI for the Handheld Daemon.";

```suggestion
    description = "The main UI for the Handheld Daemon";
```
