From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sat, 03 Oct 2026 17:08:13 +0000
Message-ID: <560397.rc4174064431@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r4174064431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003170813.N9p9WwY_b9yLyhMb1gwwvJ0SnkwNUKD3jdPw4Pswjrs@z>

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -81,12 +133,53 @@ in
> [...]
> -                Enabling this option is useful when hosting on a public network/the Internet
> -              '';
> +              webUIEnabled = mkOption {
> +                type = types.bool;
> +                default = true;
> +                example = false;
> +                description = ''
> +                  Should suwayomi-server serve a the webui package?

```suggestion
                  Whether suwayomi-server should serve the webui.
```
