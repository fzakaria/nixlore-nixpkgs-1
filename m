From: "MichaelCDormann" <MichaelCDormann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-tui: init at 0.3.0
Date: Tue, 27 Feb 2024 03:42:46 +0000
Message-ID: <291476.rc1503595179@nixpkgs.nixlore.dev>
In-Reply-To: <291476.rc1503570860@nixpkgs.nixlore.dev>
References: <291476@nixpkgs.nixlore.dev> <291476.rc1503570860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291476#discussion_r1503595179
X-GitHub-Login: MichaelCDormann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roon-tui/package.nix b/pkgs/by-name/ro/roon-tui/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "A Roon Remote for the terminal";
> +    homepage = "https://github.com/TheAppgineer/roon-tui";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ MichaelCDormann ];
> +    platforms = [ "x86_64-linux" ];

Thanks, done!
