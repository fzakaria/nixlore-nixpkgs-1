From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec: init at 0-unstable-2015-03-06
Date: Sat, 25 May 2024 18:17:48 +0000
Message-ID: <314652.rc1614795179@nixpkgs.nixlore.dev>
In-Reply-To: <314652.rc1614791369@nixpkgs.nixlore.dev>
References: <314652@nixpkgs.nixlore.dev> <314652.rc1614791369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314652#discussion_r1614795179
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/srec/default.nix b/pkgs/development/embedded/srec/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    mkdir -p $out/bin
> +    cp bin2srec $out/bin
> +  '';
> +  meta = with lib; {
> +    description = "Binaries to convert Motorola SREC (S-Record) hex files";
> +    homepage = "https://github.com/arkku/srec";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ simoneruffini ];

It doesn't have a main program it has two complementary programs, one to convert from binary file to srec format and the other in the inverse direction
