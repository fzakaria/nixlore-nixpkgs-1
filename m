From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Tue, 17 Oct 2023 01:54:49 +0000
Message-ID: <261315.c1765531729@nixpkgs.nixlore.dev>
In-Reply-To: <261315@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#issuecomment-1765531729
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to end up a mass rebuild.
I need to do some big changes to ``rocmPackages`` and include ``config.rocmSupport``.
I think I'll do one PR that does the whole of ``rocmPackages``, and several other smaller PRs for adding proper rocm support like ``cudaSupport``.
Putting this on hold for a while, thanks for the review.
