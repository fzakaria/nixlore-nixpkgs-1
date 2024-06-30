From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: init at 0.1.5
Date: Sun, 30 Jun 2024 20:12:00 +0000
Message-ID: <322492.rc1660276862@nixpkgs.nixlore.dev>
In-Reply-To: <322492.patch.da15a92f1f75@nixpkgs.nixlore.dev>
References: <322492@nixpkgs.nixlore.dev> <322492.patch.da15a92f1f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322492#discussion_r1660276862
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      install -D --strip bazel-bin/bant/bant "$out/bin/bant"
> +    '';
> +  };
> +
> +  meta = with lib; {
> +    description = "Bazel/Build Analysis and Navigation Tool";
> +    homepage = "http://bant.build/";
> +    license = licenses.asl20;

I think I messed that up in my original PR. This should of course be `licenses.gpl2Only`
