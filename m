From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sesh: init at 0.12.0
Date: Tue, 06 Feb 2024 01:08:00 +0000
Message-ID: <286594.rc1479107812@nixpkgs.nixlore.dev>
In-Reply-To: <286594.patch.921210c87793@nixpkgs.nixlore.dev>
References: <286594@nixpkgs.nixlore.dev> <286594.patch.921210c87793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286594#discussion_r1479107812
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ldflags = ["-s" "-w"];
> +
> +  meta = {
> +    description = "Smart session manager for the terminal";
> +    homepage = "https://github.com/joshmedeski/sesh";
> +    changelog = "https://github.com/joshmedeski/sesh/releases/tag/${src.rev}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [gwg313];

```suggestion
    maintainers = with lib.maintainers; [ gwg313 ];
```
