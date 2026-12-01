From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-mcp: init at 0.7.1
Date: Tue, 01 Dec 2026 13:31:56 +0000
Message-ID: <596104.rc4754865972@nixpkgs.nixlore.dev>
In-Reply-To: <596104@nixpkgs.nixlore.dev>
References: <596104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596104#discussion_r4754865972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201133156.1GscZCoDEgYLd_WmjdHAE2dgnN36mMYnXkZ6NG-1GSo@z>

> diff --git a/pkgs/by-name/pa/paperlessMCP/package.nix b/pkgs/by-name/pa/paperlessMCP/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  dotnetCorePackages,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  runCommand,
> +  testers,
> +}:
> +buildDotnetModule (finalAttrs: {
> +  pname = "paperlessmcp";

```suggestion
  pname = "paperless-mcp";
```

the file name should match this
