From: "noaccOS" <noaccOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astartectl: init at 23.5.0
Date: Sat, 30 Mar 2024 19:01:43 +0000
Message-ID: <300258.rc1545479802@nixpkgs.nixlore.dev>
In-Reply-To: <300258.rc1545464126@nixpkgs.nixlore.dev>
References: <300258@nixpkgs.nixlore.dev> <300258.rc1545464126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300258#discussion_r1545479802
X-GitHub-Login: noaccOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astartectl/package.nix b/pkgs/by-name/as/astartectl/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/astarte-platform/astartectl";
> +    description = "Astarte command line client utility";
> +    license = licenses.asl20;
> +    mainProgram = "astartectl";
> +    maintainers = with maintainers; [ noaccos ];
> +    platforms = platforms.all;

Thanks for the heads up, removed
