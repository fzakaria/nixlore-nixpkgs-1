From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Fri, 30 Aug 2024 00:40:12 +0000
Message-ID: <338281.rc1737563119@nixpkgs.nixlore.dev>
In-Reply-To: <338281.patch.321281bb0c94@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev> <338281.patch.321281bb0c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#discussion_r1737563119
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  versionCheckProgramArg = "version";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "nesting is a basic and opinionated daemon that sits in front of virtualization platforms. Its goal is to provide a client/server model for listing, creating and deleting pre-configured Virtual Machines intended for isolated and short-lived workloads.";

```suggestion
    description = "Basic and opinionated daemon that sits in front of virtualization platforms";
    longDescription = ''
      nesting is a basic and opinionated daemon that sits in front of 
      virtualization platforms. Its goal is to provide a client/server 
      model for listing, creating and deleting pre-configured Virtual 
      Machines intended for isolated and short-lived workloads.
    '';
```
