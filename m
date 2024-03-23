From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vidmerger: init at 0.3.2
Date: Sat, 23 Mar 2024 16:29:35 +0000
Message-ID: <297266.rc1536658085@nixpkgs.nixlore.dev>
In-Reply-To: <297266.patch.eedaca8ef1b0@nixpkgs.nixlore.dev>
References: <297266@nixpkgs.nixlore.dev> <297266.patch.eedaca8ef1b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297266#discussion_r1536658085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    cp ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  # Running cargo test -- . fails because it expects to have two mp4 files so that it can test the video merging functionalities

How does upstream test that?
