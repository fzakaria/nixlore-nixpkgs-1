From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: Improve module request form
Date: Sun, 02 Mar 2025 02:41:08 +0000
Message-ID: <386288.rc1976527794@nixpkgs.nixlore.dev>
In-Reply-To: <386288.patch.b2a7c5d9d13e@nixpkgs.nixlore.dev>
References: <386288@nixpkgs.nixlore.dev> <386288.patch.b2a7c5d9d13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386288#discussion_r1976527794
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/07_module_request.yml b/.github/ISSUE_TEMPLATE/07_module_request.yml
> @@ -19,27 +19,10 @@ body:
>          Welcome to Nixpkgs. Please replace the **`Module Request: nixos/MODULENAME`** template above with the correct module name (As seen in the [NixOS Option Search](https://search.nixos.org/options)).
>  
>          > [!TIP]
> -        > For instance, if you were filing a request against the missing `hello` module, your title would be as follows:
> -        > `Module Request: nixos/hello`
> +        > For instance, if you were filing a request for a new `services.hello` / `programs.hello` / `hardware.hello` module, your title would be as follows:

I intentionally omitted the `{services,programs,hardware}` categories because it's simply not scalable to add them here. There's also `appstream`, `boot`, `colours`, `console`, `containers`, `documentation`, `ec2`, `environment`, `fileSystems`, `fonts`, `gtk`, `i18n`, `image`, `networking`, `nix`, `nixops`, `nixpkgs`, `oci`, `openstack`, `power`, `powerManagement`, `qt`, `security`, `sound`, `specialisation`, `swapDevices`, `system`, `systemd`, `time`, `users`, `virtualisation`, `xdg`, `zramSwap` and a few internal categories. Adding them here is not feasible, so most PRs/Issues opt for a simple `nixos/MODULENAME` template instead.
