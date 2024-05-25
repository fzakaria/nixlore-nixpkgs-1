From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec: init at 0-unstable-2015-03-06
Date: Sat, 25 May 2024 19:29:14 +0000
Message-ID: <314652.rc1614833466@nixpkgs.nixlore.dev>
In-Reply-To: <314652.rc1614826800@nixpkgs.nixlore.dev>
References: <314652@nixpkgs.nixlore.dev> <314652.rc1614826800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314652#discussion_r1614833466
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srec/package.nix b/pkgs/by-name/sr/srec/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cp srec2bin "$out/bin"
> +  '';
> +
> +  meta = {
> +    description = "Binaries to convert Motorola SREC (S-Record) hex files";
> +    homepage = "https://github.com/arkku/srec";
> +    license = lib.licenses.mit;
> +    platfroms = lib.platforms.unix;

How's that possible it didn't catch it on my local machine?
