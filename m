From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-timelogs: init at 0.3.0
Date: Tue, 27 Aug 2024 13:27:49 +0000
Message-ID: <337461.rc1732853772@nixpkgs.nixlore.dev>
In-Reply-To: <337461.rc1732847410@nixpkgs.nixlore.dev>
References: <337461@nixpkgs.nixlore.dev> <337461.rc1732847410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337461#discussion_r1732853772
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-timelogs/package.nix b/pkgs/by-name/gi/gitlab-timelogs/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      CLI utility to support you with your time logs in GitLab.
> +
> +      gitlab-timelogs is not associated with the official GitLab project!
> +    '';
> +    homepage = "https://github.com/phip1611/gitlab-timelogs";
> +    changelog = "https://github.com/phip1611/gitlab-timelogs/blob/v${version}/CHANGELOG.md";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ phip1611 ];

done
