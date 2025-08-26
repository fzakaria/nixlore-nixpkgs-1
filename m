From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghbackup: init at 1.13.0
Date: Tue, 26 Aug 2025 10:02:43 +0000
Message-ID: <346918.rc2300486316@nixpkgs.nixlore.dev>
In-Reply-To: <346918.patch.f3c7acc49f9e@nixpkgs.nixlore.dev>
References: <346918@nixpkgs.nixlore.dev> <346918.patch.f3c7acc49f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346918#discussion_r2300486316
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12193,6 +12193,11 @@
>      github = "lenivaya";
>      githubId = 49302467;
>    };
> +  lenny = {
> +    name = "Lenny.";
> +    matrix = "lenny@flipdot.org";
> +    keys = [ { fingerprint = "6D63 2D4D 0CFE 8D53 F5FD  C7ED 738F C800 6E9E A634"; } ];
> +  };

@LennyPenny did you not add your github handle and ID on purpose?

This makes it impossible to be requested for reviews when changes to the packages you maintain are proposed, you will not be invited to the NixOS organisation on GitHub (which comes with certain maintainer privileges) etc.

Also, is the `.` in `name = "Lenny."` on purpose, aka part of the name?
