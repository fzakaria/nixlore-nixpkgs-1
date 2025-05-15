From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: deprecate zotero_7 alias
Date: Thu, 15 May 2025 09:36:00 +0000
Message-ID: <407297.c2883187475@nixpkgs.nixlore.dev>
In-Reply-To: <407297@nixpkgs.nixlore.dev>
References: <407297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407297#issuecomment-2883187475
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, this should be removed. 
This was to ensure that the config of other users does not break in the PR I did back then, but it should have been marked as deprecated. So maybe change it to zotero as you did right now, but make it deprecated? I'm not sure how to do that or if that is even a thing.
