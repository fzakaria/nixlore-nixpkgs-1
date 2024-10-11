From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Fri, 11 Oct 2024 09:50:26 +0000
Message-ID: <334482.rc1796717824@nixpkgs.nixlore.dev>
In-Reply-To: <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1796717824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,306 @@
> [...]
> +        example = "15min";
> +        default = "30min";
> +        description = ''
> +          How often to fetch nixpkgs if `services.pr-tracker.nixpkgsClone.managedByModule`
> +          is true.
> +
> +          The format is described in
> +          {manpage}`systemd.time(7)`.

```suggestion
          The format is described in {manpage}`systemd.time(7)`.
```
