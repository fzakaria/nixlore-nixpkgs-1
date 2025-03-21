From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Fri, 21 Mar 2025 23:04:01 +0000
Message-ID: <391520.c2744645322@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-2744645322
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One wrench to throw in here, I don't know if some of the changes need to target staging.. I think we've had `tree-sitter` go through it, in the past.

I think that you are right, at least it was the case for this recent update of tree-sitter (https://github.com/NixOS/nixpkgs/pull/389796).

If I understand correctly, to achieve that, I need to update the target branch in GitHub and rebase on top of staging?
