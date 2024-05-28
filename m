From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stu: init at 0.4.2
Date: Tue, 28 May 2024 12:00:54 +0000
Message-ID: <314539.rc1617118838@nixpkgs.nixlore.dev>
In-Reply-To: <314539.rc1617083281@nixpkgs.nixlore.dev>
References: <314539@nixpkgs.nixlore.dev> <314539.rc1617083281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314539#discussion_r1617118838
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stu/package.nix b/pkgs/by-name/st/stu/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  testers,
> +}:
> +let
> +  version = "0.4.2";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "stu";
> +  inherit version;

I suggested the `let in` following https://nix.dev/guides/best-practices.html, and having this practise suggested to me by anderson torres.
