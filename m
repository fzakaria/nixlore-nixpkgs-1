From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.libc: init at 20.0.0-unstable-2024-12-08
Date: Wed, 18 Dec 2024 15:25:00 +0000
Message-ID: <363449.c2551610790@nixpkgs.nixlore.dev>
In-Reply-To: <363449@nixpkgs.nixlore.dev>
References: <363449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363449#issuecomment-2551610790
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So then why add two attributes, one that works and one that doesn't?  Why not just one libc attribute that builds as much as we can?

Is this actually useful for anything yet?  If not, maybe we should just wait until we can at least build it properly.
