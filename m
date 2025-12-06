From: "lucascool12" <lucascool12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Sat, 06 Dec 2025 10:57:22 +0000
Message-ID: <424406.c3619916984@nixpkgs.nixlore.dev>
In-Reply-To: <424406@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#issuecomment-3619916984
X-GitHub-Login: lucascool12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd purposefully avoided the symlink on the submodules because it didn't appear to do anything that was useful for packaging, but was there a specific reason that you think this was required?

Yes, the symlink is required in order to to use the foks remote helper for git.
