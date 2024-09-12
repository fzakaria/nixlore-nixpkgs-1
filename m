From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxsuite-nlp: init at 0.7.1
Date: Thu, 12 Sep 2024 01:10:51 +0000
Message-ID: <340476.rc1755939949@nixpkgs.nixlore.dev>
In-Reply-To: <340476.patch.9b16fe5f70ba@nixpkgs.nixlore.dev>
References: <340476@nixpkgs.nixlore.dev> <340476.patch.9b16fe5f70ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340476#discussion_r1755939949
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxsuite-nlp/package.nix b/pkgs/by-name/pr/proxsuite-nlp/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  doCheck = true;
> +
> +  meta = {
> +    description = "A primal-dual augmented Lagrangian solver for nonlinear programming on manifolds";
> +    homepage = "https://github.com/Simple-Robotics/proxsuite-nlp";
> +    changelog = "https://github.com/Simple-Robotics/proxsuite-nlp/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ nim65s ];

missing `platforms`
