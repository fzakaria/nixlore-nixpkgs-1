From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: `\xc2\xa0` -> ` `
Date: Wed, 02 Oct 2024 11:42:49 +0000
Message-ID: <345898.c2388438221@nixpkgs.nixlore.dev>
In-Reply-To: <345898@nixpkgs.nixlore.dev>
References: <345898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345898#issuecomment-2388438221
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not a huge fan of stripping Unicode from comments and documentation where it is semantically correct, though of course some of these seem quite arbitrary and they certainly don‘t belong in commented out code or examples. I don’t feel strongly enough to get in the way here, though.
