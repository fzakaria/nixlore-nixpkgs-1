From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitopper: init at 0.0.16
Date: Mon, 28 Oct 2024 22:03:03 +0000
Message-ID: <336510.rc1819830792@nixpkgs.nixlore.dev>
In-Reply-To: <336510.patch.fa62a40582a0@nixpkgs.nixlore.dev>
References: <336510@nixpkgs.nixlore.dev> <336510.patch.fa62a40582a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336510#discussion_r1819830792
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitopper/package.nix b/pkgs/by-name/gi/gitopper/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Gitops for non-Kubernetes folks";
> +    homepage = "https://github.com/miekg/gitopper/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
> +    mainProgram = "gitopper";

platforms = linux;

There is a build failure for Mac.
