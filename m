From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: 2.12.2 -> 2.13.2
Date: Mon, 14 Oct 2024 20:26:33 +0000
Message-ID: <323882.rc1800045917@nixpkgs.nixlore.dev>
In-Reply-To: <323882.rc1799598996@nixpkgs.nixlore.dev>
References: <323882@nixpkgs.nixlore.dev> <323882.rc1799598996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323882#discussion_r1800045917
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/insulator2/default.nix b/pkgs/applications/misc/insulator2/default.nix
> @@ -20,50 +21,65 @@
> [...]
>  
> +  patches = [
> +    # see: https://github.com/andrewinci/insulator2/pull/733
> +    (fetchpatch {
> +      name = "fix-rust-1.80.0";
> +      url = "https://github.com/andrewinci/insulator2/commit/7dbff0777c4364eec68cf90488d99f06b11dfa98.patch";
> +      hash = "sha256-P8rBufYpREP5tOO9vSymvms4f2JbsUEjK7/yn9P7gYk=";
> +    })

i submitted one week ago: https://github.com/andrewinci/insulator2/pull/733

i guess this will take much time...
