From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Tue, 19 Mar 2024 18:29:20 +0000
Message-ID: <297212.rc1530894054@nixpkgs.nixlore.dev>
In-Reply-To: <297212.r1947058878@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev> <297212.r1947058878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#discussion_r1530894054
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoAddDriverRunpathHook/auto-add-driver-runpath-hook.sh b/pkgs/by-name/au/autoAddDriverRunpathHook/auto-add-driver-runpath-hook.sh
> @@ -0,0 +1,34 @@
> [...]
> +)
> +
> +# Emit warning during build that this has been renamed
> +if [ -n "${dontUseAutoAddOpenGLRunpath-}" ]; then
> +    echo "dontUseAutoAddOpenGLRunpath has been deprecated, please use dontUseAutoAddDriverRunpath instead"
> +fi
> +
> +# Respect old toggle value to allow for people to gracefully transition

shall we link to the relevant PRs/issues here? o/w it's a little confusing what the plan is for this migration and what the current status is on that plan
