From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 10:45:55 +0000
Message-ID: <388463.rc2151946178@nixpkgs.nixlore.dev>
In-Reply-To: <388463.r2934923152@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.r2934923152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151946178
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_fts_xapian/generic.nix b/pkgs/by-name/do/dovecot_fts_xapian/generic.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +
> +  configureFlags = [
> +    # referencing the patched dovecot-config created in postPatch
> +    "--with-dovecot=/build/source/dovecot"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
