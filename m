From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Fri, 30 May 2025 22:01:27 +0000
Message-ID: <411160.rc2116717040@nixpkgs.nixlore.dev>
In-Reply-To: <411160.rc2116550848@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev> <411160.rc2116550848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#discussion_r2116717040
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviews.yml b/.github/workflows/reviews.yml
> @@ -0,0 +1,92 @@
> +name: Reviews

Right now, this part only does maintainers, not owners. The `ci/OWNERS` are still done via the `codeowners-v2.yml` workflow. I would like to eventually merge the two, but that is a bigger project.

I added a comment along the lines of yours minus the owner part.
