From: "peret" <peret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parallel-disk-usage (pdu): init at 0.9.0
Date: Sun, 04 Feb 2024 21:09:11 +0000
Message-ID: <280371.rc1477438555@nixpkgs.nixlore.dev>
In-Reply-To: <280371.rc1477430618@nixpkgs.nixlore.dev>
References: <280371@nixpkgs.nixlore.dev> <280371.rc1477430618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280371#discussion_r1477438555
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parallel-disk-usage/package.nix b/pkgs/by-name/pa/parallel-disk-usage/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = with lib; {
> +    description = "Highly parallelized, blazing fast directory tree analyzer";
> +    homepage = "https://github.com/KSXGitHub/parallel-disk-usage";
> +    license = licenses.asl20;
> +    maintainers = [maintainers.peret];
> +    mainProgram = "pdu";
> +    platforms = platforms.all;
> +    badPlatforms = ["aarch64-linux"];

Yes, my assumption was that the test case might fail on aarch64-linux only, so this was my attempt to work around that.

Thank you for the review! I will make the suggested changes and raise an issue in the original repo.
