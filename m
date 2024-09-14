From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sat, 14 Sep 2024 21:26:16 +0000
Message-ID: <330708.rc1759827767@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1749699500@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1749699500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1759827767
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,199 @@
> [...]
> +      `{ host = [ '''127\.0\.0\.1''' "::1" ]; }` in Nix corresponds to
> +      ```xml
> +      <net><post_allow>
> +        <host>127\.0\.0\.1</host>
> +        <host>::1</host>
> +      </post_allow></net>
> +      ```
> +      in `coolwsd.xml`, or `--o:net.post_allow.host[0]='127\.0\.0\.1 --o:net.post_allow.host=::1` in

Fixed.
