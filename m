From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 24.11 -> 25.02.5
Date: Mon, 24 Mar 2025 15:21:45 +0000
Message-ID: <392737.rc2010399944@nixpkgs.nixlore.dev>
In-Reply-To: <392737.patch.3e76f46fb933@nixpkgs.nixlore.dev>
References: <392737@nixpkgs.nixlore.dev> <392737.patch.3e76f46fb933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392737#discussion_r2010399944
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -31,90 +31,74 @@
> [...]
> -  version = "24.11";
> -  rev = "87ccd24efd0ea635558b1679614b6763e4f514eb";
> +  version = "25.02";
> +  rev = "038d85b1d9e1896e93a3e4a26f600c79ddc33611";
> +
> +  srcHash = "sha256-PyXgFsrfGKBdk0VjtA52GmZ6fhO9lE3mXQQEU/GkfDk=";
> +  cargoHash = "sha256-VOonXcW5jbBTZDReMHYZG1efGp5OsHogfO8CitqJRi4=";
> +  yarnHash = "sha256-HOluQh3hBi97N4B1rQ3SeG8kq3TcaPpHoem6qpy4UmE=";

The main goal of shuffling these all to here is so people `lib.fakeHash` out the `yarnHash` on updates, since FOD hashes are otherwise quite easy to miss and get confusing errors from.
