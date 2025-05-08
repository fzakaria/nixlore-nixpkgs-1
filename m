From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: wrap maintainers attribute to include team members
Date: Thu, 08 May 2025 08:03:18 +0000
Message-ID: <402991.c2862139353@nixpkgs.nixlore.dev>
In-Reply-To: <402991@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991#issuecomment-2862139353
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We also didn't backport this; it was another mishap caused by changing files in the `ci/` directory.

The idea for the automated backport label whenever you touch `ci/` (except OWNERS) is, that we don't want a diff between stable and unstable for the workflows/ and ci/ folders. This will allow us to easily backport other changes related to CI whenever they come up, without hitting conflicts.

Thus, I opened #405159 to do just that.
