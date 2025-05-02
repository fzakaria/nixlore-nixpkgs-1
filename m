From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: Improve module request form
Date: Fri, 02 May 2025 19:14:11 +0000
Message-ID: <386288.rc2072044313@nixpkgs.nixlore.dev>
In-Reply-To: <386288.rc1976527794@nixpkgs.nixlore.dev>
References: <386288@nixpkgs.nixlore.dev> <386288.rc1976527794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386288#discussion_r2072044313
X-GitHub-Login: wolfgangwalther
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

I agree with @SigmaSquadron here, let's keep the prefix out.
