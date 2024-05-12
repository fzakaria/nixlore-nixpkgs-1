From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 00:55:19 +0000
Message-ID: <305538.rc1597528907@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597528907
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  patches = [
> +    # Shutdown and close sockets cleanly
> +    # PR at https://github.com/cyrusimap/cyrus-imapd/pull/3278
> +    (fetchpatch {
> +      url = "https://github.com/cyrusimap/cyrus-imapd/commit/bcfa4363e29e2a38e72da83e0fd99aa7d0e99837.patch";
> +      sha256 = "sha256-WpQ5ucXNEE4+qtnmnWAp4e9gRDstUzMbOnmnHMZ9J30=";

```suggestion
      hash = "sha256-WpQ5ucXNEE4+qtnmnWAp4e9gRDstUzMbOnmnHMZ9J30=";
```
