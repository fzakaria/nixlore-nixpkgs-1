From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buckets: init at 0.75.0
Date: Sat, 05 Oct 2024 13:44:14 +0000
Message-ID: <346573.rc1788598980@nixpkgs.nixlore.dev>
In-Reply-To: <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
References: <346573@nixpkgs.nixlore.dev> <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346573#discussion_r1788598980
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      x86_64-linux = "sha256-Gj/VDsV+ks8bhsFwU47+oBmsYOa0lQMHZeqQ3/IHm9E=";
> +      aarch64-linux = "sha256-9pIT7iiarHBtHRdX5lqdfmJLJLMkugqZdprBZm5g1A8=";
> +    }
> +    .${system} or throwSystem;
> +
> +  pname = "buckets";
> +  version = "0.75.0";
> +  nameExecutable = pname;

`nameExecuteable` is not used.
