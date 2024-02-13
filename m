From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: partially fix cross-compilation
Date: Tue, 13 Feb 2024 06:55:43 +0000
Message-ID: <288465.c1940525663@nixpkgs.nixlore.dev>
In-Reply-To: <288465@nixpkgs.nixlore.dev>
References: <288465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288465#issuecomment-1940525663
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Apologies for the trouble, but I'll try to get it squared away. I think the basics of this are working, but my confidence is low that this is idiomatically correct.

Fair warning that this doesn't appear to be enough for your motivating case of xdg-utils. At various points testing this I identified both `lockfileProgs` and `procmail` as additional cross blockers.
