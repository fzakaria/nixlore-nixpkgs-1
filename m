From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add auto-update script for hexfiend
Date: Thu, 25 Jul 2024 22:14:58 +0000
Message-ID: <302391.c2251491724@nixpkgs.nixlore.dev>
In-Reply-To: <302391@nixpkgs.nixlore.dev>
References: <302391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302391#issuecomment-2251491724
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a good question. From reading the codebase, I understood that they are equivalent means of reaching the same goal.

Can you clarify? `nix-update-script` is the preferred way if updating doesn't require any custom logic

Is there any reason we should use a custom update script over `nix-update-script`?
