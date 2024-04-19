From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Fri, 19 Apr 2024 17:11:04 +0000
Message-ID: <298209.rc1572678928@nixpkgs.nixlore.dev>
In-Reply-To: <298209.patch.1328c06ee471@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev> <298209.patch.1328c06ee471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#discussion_r1572678928
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "FUOTA server which can be used together with ChirpStack Application Server";
> +    homepage = "https://www.chirpstack.io/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ stv0g ];
> +    platforms = [

I think there's a shortcut for this.
