From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcdreforged: init at 2.12.3
Date: Sun, 09 Jun 2024 20:41:53 +0000
Message-ID: <312413.rc1632388905@nixpkgs.nixlore.dev>
In-Reply-To: <312413.rc1632383203@nixpkgs.nixlore.dev>
References: <312413@nixpkgs.nixlore.dev> <312413.rc1632383203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312413#discussion_r1632388905
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  python3,
> +  testers,
> +  mcdreforged,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "mcdreforged";
> +  version = "2.12.3";

Hi Sandro,

I wish I could understand your approach.

Between opening PR and leaving them without maintenance for months and this pattern of reviewing PRs after they are merged is becoming common, and honestly, I don't see the point. 

First, you're wasting your time. Since you mentioned on Matrix that you’re "a busy man", I don’t see how this is beneficial for either you or the PR author.

Second, given your expertise with Nix, it would likely be faster and more efficient for you to provide a PR to address the issue directly.

Third, this particular PR had been awaiting review/merge for 3 weeks. Only after it was merged did you provide a review. Do you understand how frustrating this is for contributors?
