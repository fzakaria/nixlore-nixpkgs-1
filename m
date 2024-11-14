From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-fuota-server: init at 3.0.0-test.4-unstable-2024-04-02
Date: Thu, 14 Nov 2024 02:46:11 +0000
Message-ID: <353920.rc1841488465@nixpkgs.nixlore.dev>
In-Reply-To: <353920.patch.4344d8e575f2@nixpkgs.nixlore.dev>
References: <353920@nixpkgs.nixlore.dev> <353920.patch.4344d8e575f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353920#discussion_r1841488465
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  vendorHash = "sha256-dTmHkauFelqMo5MpB/TyK5yVax5d4/+g9twjmsRG3e0=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  doCheck = false;

Reason in comment
