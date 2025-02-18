From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiddler-everywhere: init at 6.1.0
Date: Tue, 18 Feb 2025 01:37:46 +0000
Message-ID: <382983.rc1958936954@nixpkgs.nixlore.dev>
In-Reply-To: <382983@nixpkgs.nixlore.dev>
References: <382983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382983#discussion_r1958936954
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fiddler/package.nix b/pkgs/by-name/fi/fiddler/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "The free web debugging proxy by Telerik";
> +    homepage = "https://www.telerik.com/fiddler";
> +    license = lib.licenses.fiddler;
> +    mainProgram = "fiddler";
> +    maintainers = with lib.maintainers; [ ];

I'll put myself on there. Shouldn't be too hard to maintain fortunately.
