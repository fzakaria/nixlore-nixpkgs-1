From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at 0.14.171
Date: Fri, 22 Dec 2023 12:11:26 +0000
Message-ID: <275556.rc1435005270@nixpkgs.nixlore.dev>
In-Reply-To: <275556.rc1434982428@nixpkgs.nixlore.dev>
References: <275556@nixpkgs.nixlore.dev> <275556.rc1434982428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275556#discussion_r1435005270
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      command = "tigerbeetle version";
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    homepage = "https://tigerbeetle.com/";
> +    description = "The distributed financial transactions database designed for mission critical safety and performance.";

I usually just take the description on the GitHub page of the project, but I agree that description was very subjective. They have another description on their README which was better, and I adapted it to be shorter.
