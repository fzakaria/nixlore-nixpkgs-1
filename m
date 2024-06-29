From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Sat, 29 Jun 2024 07:13:00 +0000
Message-ID: <319818.rc1659641175@nixpkgs.nixlore.dev>
In-Reply-To: <319818.rc1659404684@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.rc1659404684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1659641175
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/CleverCloud/clever-tools";
> +    changelog = "https://github.com/CleverCloud/clever-tools/blob/${version}/CHANGELOG.md";
> +    description = "Deploy on Clever Cloud and control you applications, add-ons, services from command line";
> +    license = licenses.asl20;
> +    mainProgram = "clever";
> +    maintainers = with maintainers; [ floriansanderscc ];

Yes definitely, thanks!
