From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres-lsp: 0-unstable-2024-03-24 -> 0.5.0
Date: Sat, 19 Apr 2025 18:21:16 +0000
Message-ID: <395576.r2780067251@nixpkgs.nixlore.dev>
In-Reply-To: <395576@nixpkgs.nixlore.dev>
References: <395576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395576#pullrequestreview-2780067251
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, that we can see an actual diff and the changes you made, I suggest you split this into two commits:
- One commit to "modernize" the package with some refactors (finalAttrs, with lib, maybe other things (?)).
- One commit to make the update together with the required changes.

Otherwise it's hard to tell what belongs to the update and what does not.
