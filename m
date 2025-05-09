From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add overview information for redirects checks
Date: Fri, 09 May 2025 22:02:10 +0000
Message-ID: <405649.rc2082556328@nixpkgs.nixlore.dev>
In-Reply-To: <405649.patch.fbcd74372cee@nixpkgs.nixlore.dev>
References: <405649@nixpkgs.nixlore.dev> <405649.patch.fbcd74372cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405649#discussion_r2082556328
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -19,9 +19,7 @@ The above instructions don't deal with the appendix of available `configuration.
>  
>  ## Testing redirects {#sec-contributing-redirects}
>  
> -Once you have a successful build, you can open the relevant HTML (path mentioned above) in a browser along with the anchor, and observe the redirection.
> -
> -Note that if you already loaded the page and *then* input the anchor, you will need to perform a reload. This is because browsers do not re-run client JS code when only the anchor has changed.
> +Check further context and instructions in the [Nixpkgs manual docs README](../../../doc/README.md#redirects-check).

It's really just one or two sentences of overlap which IMO we should write out here, and then do a full example for nixos modules, and adding aliases and what not.
