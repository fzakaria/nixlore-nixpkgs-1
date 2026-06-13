From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkdown: init at 1.6.1
Date: Sat, 13 Jun 2026 19:41:53 +0000
Message-ID: <422160.rc3408508015@nixpkgs.nixlore.dev>
In-Reply-To: <422160.rc3408438882@nixpkgs.nixlore.dev>
References: <422160@nixpkgs.nixlore.dev> <422160.rc3408438882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422160#discussion_r3408508015
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkdown/package.nix b/pkgs/by-name/qu/quarkdown/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    # "module": "sha256-v/C1GHP4JfDi7Y5B71yPoNGAzU4fYESqtdJ69d5/Iqk=",
> +    # "pom": "sha256-o1Kp2Kf3hXwTMQTU60+ijNnayF6af08dyWiuYhE9jvA="
> +    # },
> +    data = ./deps.json;
> +  };
> +  __darwinAllowLocalNetworking = true;
> +  gradleFlags = [
> +    # Was in the nixpkgs gradle docs; I'm not going to remove it

s/Acoreding/According/
