From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keila: init at 0.15.1
Date: Thu, 14 Nov 2024 16:52:34 +0000
Message-ID: <296181.rc1842581970@nixpkgs.nixlore.dev>
In-Reply-To: <296181.patch.d7f0f9e21717@nixpkgs.nixlore.dev>
References: <296181@nixpkgs.nixlore.dev> <296181.patch.d7f0f9e21717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296181#discussion_r1842581970
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keila/default.nix b/pkgs/servers/keila/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit beamPackages lib;
> +  };
> +
> +  meta = with lib; {
> +    description = "Keila is an Open Source alternative to newsletter tools like Mailchimp or Sendinblue.";
> +    homepage = "https://keila.io";
> +    license = licenses.agpl3;
> +    platforms = platforms.unix;

New packages must have a maintainer.
