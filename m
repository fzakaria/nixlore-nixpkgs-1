From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pace: init at 0.15.2
Date: Sun, 14 Apr 2024 11:34:43 +0000
Message-ID: <303997.rc1564644332@nixpkgs.nixlore.dev>
In-Reply-To: <303997.patch.57f408c562d6@nixpkgs.nixlore.dev>
References: <303997@nixpkgs.nixlore.dev> <303997.patch.57f408c562d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303997#discussion_r1564644332
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pace/package.nix b/pkgs/by-name/pa/pace/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +        --fish <($out/bin/pace setup completions fish) \
> +        --zsh <($out/bin/pace setup completions zsh)
> +    '';
> +
> +    meta = with lib; {
> +      description = "Mindful Time Tracking: Simplify Your Focus and Boost Productivity Effortlessly.";
> +      homepage = "https://github.com/pace-rs/pace";
> +      license = licenses.agpl3;

nonexistent license, please choose a license that exists (agpl3Only or agpl3Plus, depending on upstream)
