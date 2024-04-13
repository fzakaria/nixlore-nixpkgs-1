From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: init at 27-rc2
Date: Sat, 13 Apr 2024 01:01:42 +0000
Message-ID: <303750.rc1563475663@nixpkgs.nixlore.dev>
In-Reply-To: <303750.patch.92b656e0446a@nixpkgs.nixlore.dev>
References: <303750@nixpkgs.nixlore.dev> <303750.patch.92b656e0446a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303750#discussion_r1563475663
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -77,6 +79,7 @@ else libGL != null && libGLU != null && wxGTK != null && xorg != null);
>  
>  assert odbcSupport -> unixODBC != null;
>  assert javacSupport -> openjdk11 != null;
> +assert exdocSupport -> exdoc != null;

If you enable exdocSupport, you'll need exdoc.
