From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: switch to NIXPKGS_CI specific variables
Date: Wed, 15 Jan 2025 09:30:51 +0000
Message-ID: <373935.c2592114744@nixpkgs.nixlore.dev>
In-Reply-To: <373935@nixpkgs.nixlore.dev>
References: <373935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373935#issuecomment-2592114744
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we use the new token for the codeowners workflow, too? (Not sure whether it has the right permissions)

`nixpkgs-ci` has the permissions I believe, but no we should not use it there. `nix-owners` bot only has access to requesting review, adding labels and other non-write permissions, and for security reasons, apps/workflows should only have access to the things that are deemed absolutely necessary.
