From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-toolsai.jupyter: drop synthetic install timestamp
Date: Fri, 11 Dec 2026 12:01:21 +0000
Message-ID: <598415.r6298211250@nixpkgs.nixlore.dev>
In-Reply-To: <598415@nixpkgs.nixlore.dev>
References: <598415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598415#pullrequestreview-6298211250
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I am no longer using this extension anymore. However I was the one that added this `__metadata` field and from memory, it was merely a workaround to prevent vscode from attempting to rewrite the extension's `package.json` (resulting in read-only filesystem error) by ensuring it already held the information it would have written there. If it still loads this extension without any errors and fixes the issue, I think it's an update over the previous workaround. It just now works better with the current version of this broken vscode extension system.

Reviewed-by: jraygauthier <jraygauthier@users.noreply.github.com>
