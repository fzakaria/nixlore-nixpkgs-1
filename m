From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update to fix logmein-hamachi/default.nix
Date: Wed, 18 Oct 2023 20:03:25 +0000
Message-ID: <261829.c1769237051@nixpkgs.nixlore.dev>
In-Reply-To: <261829@nixpkgs.nixlore.dev>
References: <261829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261829#issuecomment-1769237051
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your first contribution. You may want to check the contribution.md that was initially linked in the PR template (you can grab the link easiest from another PR with template)
Your commit message, does not follow the desired format.
In addition your PR is targeting a protected branch, that is advanced by the build Infrastructure. In your case the PR should target master.

Beside the format things, the overall change make sense to me, the `www.` subdomain does also for me link to something broken. possibly they messed something up with their DNS config.
