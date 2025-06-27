From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.control: init at 0.10.1
Date: Fri, 27 Jun 2025 19:49:27 +0000
Message-ID: <417209.rc2172764916@nixpkgs.nixlore.dev>
In-Reply-To: <417209.rc2172156158@nixpkgs.nixlore.dev>
References: <417209@nixpkgs.nixlore.dev> <417209.rc2172156158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417209#discussion_r2172764916
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19463,6 +19463,17 @@
> [...]
>      githubId = 89916;
>    };
> +  Peter3579 = {
> +    github = "Peter3579";
> +    githubId = 170885528;
> +    name = "Peter3579";
> +  };
> +  petercommand = {

Well, I planned to become the maintainer of the package:
 `maintainers = with lib.maintainers; [ Peter3579 ];`
 
The one below came in by resolving a merge conflict on the web-interface. I removed the merge marks and unfortunately foreign code was added to my PR. Not sure how to do this correctly. I could try to fix this on Monday when having access to my git repo again.
