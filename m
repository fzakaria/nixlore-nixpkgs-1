From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "NixOS Integration Tests: Enable again for darwin"
Date: Thu, 11 Apr 2024 04:42:50 +0000
Message-ID: <303187.c2048916398@nixpkgs.nixlore.dev>
In-Reply-To: <303187@nixpkgs.nixlore.dev>
References: <303187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303187#issuecomment-2048916398
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you everyone for trying to clarify. I do/did understand that the patch was blocking evaluation and would need to be reverted *quickly* to unblock others.

I do however not understand how the concatenation of the lists linux ++ darwin breaks evaluation. Thank you @lilyinstarlight for suggesting to use `references`, but i don't understand how to use this (the comment above also do not help me understand what this is supposed to do and where to place it). Can you please give me an example? Also, what do you mean with "remove this conditional" - i never added a conditional?
