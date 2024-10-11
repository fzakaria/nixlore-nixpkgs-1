From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Fri, 11 Oct 2024 09:50:18 +0000
Message-ID: <334482.rc1796717677@nixpkgs.nixlore.dev>
In-Reply-To: <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1796717677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,306 @@
> [...]
> +        default = true;
> +        description = ''
> +          Whether you want this service to manage a clone of the nixpkgs
> +          repo in `services.pr-tracker.dataDir`.
> +
> +          According to pr-tracker's about page:
> +          The program must be supplied with a local checkout of the monitored
> +          git repository.

```suggestion
          Whether you want this service to manage itself a clone of the nixpkgs
          repository to work with in `services.pr-tracker.dataDir`.
```
that reads strange
