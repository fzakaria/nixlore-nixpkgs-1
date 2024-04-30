From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt: init at v0.4.2
Date: Tue, 30 Apr 2024 15:57:56 +0000
Message-ID: <308015.rc1585104199@nixpkgs.nixlore.dev>
In-Reply-To: <308015.rc1585068444@nixpkgs.nixlore.dev>
References: <308015@nixpkgs.nixlore.dev> <308015.rc1585068444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308015#discussion_r1585104199
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt/package.nix b/pkgs/by-name/tt/tt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Typing test in the terminal written in Go";
> +    homepage = "https://github.com/lemnos/tt";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ vinetos ];
> +    platforms = platforms.linux;

@Sail0rd, the GitHub tests (see checks below) will test building the package on macOS for you. In case there be any issues with building on a platform you are unable to test on, feel free to ping folks here or over on discourse and see if any one can help out 🙂
