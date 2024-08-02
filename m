From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.homf: init at 1.0.0
Date: Fri, 02 Aug 2024 00:52:33 +0000
Message-ID: <331550.rc1701053717@nixpkgs.nixlore.dev>
In-Reply-To: <331550.patch.db150cf9939c@nixpkgs.nixlore.dev>
References: <331550@nixpkgs.nixlore.dev> <331550.patch.db150cf9939c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331550#discussion_r1701053717
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/homf/default.nix b/pkgs/development/python-modules/homf/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # pytestFlagsArray = [ "-m 'not network'" ];
> +
> +  meta = with lib; {
> +    description = "Asset download tool for GitHub Releases, PyPi, etc.";
> +    mainProgram = "homf";
> +    homepage = "https://github.com/duckinator/homf";
> +    maintainers = with maintainers; [ nicoo ];
> +    platforms = platforms.all;

```suggestion
```
Since it does not work on platforms not supported by nixpkgs python, it should adopt the python default.
