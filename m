From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdhtml: init at 0.2.2
Date: Tue, 26 Aug 2025 10:23:40 +0000
Message-ID: <261671.rc2300534141@nixpkgs.nixlore.dev>
In-Reply-To: <261671.patch.9d193512a7cb@nixpkgs.nixlore.dev>
References: <261671@nixpkgs.nixlore.dev> <261671.patch.9d193512a7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261671#discussion_r2300534141
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17745,6 +17745,10 @@
>      githubId = 13155277;
>      name = "Tom Houle";
>    };
> +  tomkoid = {
> +    email = "tomaszierl@outlook.com";
> +    name = "Tomkoid";
> +  };

@tomkoid did you not add your GitHub handle / ID on purpose? And if that's not the case, would you be OK when I reapply bc0adb23897c2d9a3016d221259ef25f2a140ab1, which was reverted in 25fd8d0f8191828f74e8465e5399dc84ebaafdb0, because it was applied without your consent.

Without a handle, you would not be pinged for review when a PR towards the packages you maintain is made and you'd also not be invited to the NixOS org, which comes with maintainer privileges. It's also harder for us to see whether you're still active as a maintainer or not, because we can't connect the dots between this maintainer handle and the respective github searches our tooling does.
