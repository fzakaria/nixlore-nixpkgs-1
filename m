From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Mon, 02 Sep 2024 18:45:31 +0000
Message-ID: <264126.c2325198765@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2325198765
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Feyorsh Turns out the upstreamed Giac patches I mentioned (which you migrated to in https://github.com/NixOS/nixpkgs/pull/264126/commits/1d1710cd34a47eb75db7bacc812a8e927f1e3cf6) do not exactly match your previous version, and everything works before the change I suggested. Apologies, I should have tested it before making the suggestion.

If you reinstate `remove-old-functional-patterns.patch`, fix the sympow formatting error (as determined by the automatic checks) and autosquash the fixups, I can merge this. Let me know if you prefer that I do it instead (I'd be happy to).
