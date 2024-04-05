From: "arduano" <arduano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpustat: init at 0.1.5
Date: Fri, 05 Apr 2024 12:22:22 +0000
Message-ID: <292338.rc1553530860@nixpkgs.nixlore.dev>
In-Reply-To: <292338.rc1553515472@nixpkgs.nixlore.dev>
References: <292338@nixpkgs.nixlore.dev> <292338.rc1553515472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292338#discussion_r1553530860
X-GitHub-Login: arduano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple utility for viewing GPU utilization";
> +    homepage = "https://github.com/arduano/gpustat";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ arduano ];
> +    mainProgram = "gpustat";

I don't believe so. I'm not sure how it would interact with drivers on other platforms, but I imagine it would work just fine on aarch64, even though I have no way of testing.
