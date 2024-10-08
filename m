From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdkit: init at 1.40.4
Date: Tue, 08 Oct 2024 06:28:59 +0000
Message-ID: <345918.rc1791271938@nixpkgs.nixlore.dev>
In-Reply-To: <345918.patch.9d0f47a5bb8e@nixpkgs.nixlore.dev>
References: <345918@nixpkgs.nixlore.dev> <345918.patch.9d0f47a5bb8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345918#discussion_r1791271938
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbdkit/package.nix b/pkgs/by-name/nb/nbdkit/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
> +
> +  meta = {
> +    homepage = "https://gitlab.com/nbdkit/nbdkit";
> +    description = "NBD server with stable plugin ABI and permissive license.";
> +    license = with lib.licenses; bsd3;
> +    # maintainers = with maintainers; [ lukts30 ];

You can rebase onto master now, and enable this maintainers line.
