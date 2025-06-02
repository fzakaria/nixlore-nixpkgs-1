From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add max06
Date: Mon, 02 Jun 2025 06:43:43 +0000
Message-ID: <413015.c2929055667@nixpkgs.nixlore.dev>
In-Reply-To: <413015@nixpkgs.nixlore.dev>
References: <413015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413015#issuecomment-2929055667
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the main idea is to preserve the git history, and gpg signatures of the commits. while this could probably be done on some occasions, I am not sure if this is even allowed by the merge policy

nixpkgs allows all merge types, but normal merges are strongly preferred. Rebase merges are almost never used, but squash merges are occasionally useful to fix a commit message (like here).

In any case you could have put this and #413019 in one PR too.
