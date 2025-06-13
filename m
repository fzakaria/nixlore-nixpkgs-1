From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ci: init
Date: Fri, 13 Jun 2025 15:59:22 +0000
Message-ID: <416459.rc2145420232@nixpkgs.nixlore.dev>
In-Reply-To: <416459.rc2145392645@nixpkgs.nixlore.dev>
References: <416459@nixpkgs.nixlore.dev> <416459.rc2145392645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416459#discussion_r2145420232
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -186,6 +186,20 @@ with lib.maintainers;
>      shortName = "Categorization";
>    };
>  
> +  ci = {
> +    members = [
> +      azuwis

The key thing, as I see it, is to maintain the "story" of what we're doing with Nixpkgs CI. Most PRs are building on previous work and reacting to new information gathered from previous attempts. It's hard to review ~anything in the GitHub actions universe due to the insane semantics (a canceled workflow succeeded for the purposes of running a future workflow which depended on it?!) and opaque data types and values.

What I see you doing on @wolfgangwalther's recent PRs is giving good reviews with questions that lead to the PR being higher quality, and saying yes when it's moving the whole story forward. That's what I want, and what I personally try to deliver.
