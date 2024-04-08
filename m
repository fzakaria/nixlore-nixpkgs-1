From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiramisu: 2.0.20211107 -> 2.0-unstable-2023-03-29
Date: Mon, 08 Apr 2024 01:57:31 +0000
Message-ID: <302397.rc1555148367@nixpkgs.nixlore.dev>
In-Reply-To: <302397.rc1555088279@nixpkgs.nixlore.dev>
References: <302397@nixpkgs.nixlore.dev> <302397.rc1555088279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302397#discussion_r1555148367
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Sweets";
>      repo = pname;
> -    rev = version;
> -    sha256 = "1n1x1ybbwbanibw7b90k7v4cadagl41li17hz2l8s2sapacvq3mw";
> +    rev = "5dddd83abd695bfa15640047a97a08ff0a8d9f9b";
> +    sha256 = "sha256-owYk/YFwJbqO6/dbGKPE8SnmmH4KvH+o6uWptqQtpfI=";

Totally missed that, thanks for noticing!
