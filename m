From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: MediaWiki Explicit Admin username
Date: Tue, 02 Apr 2024 17:00:44 +0000
Message-ID: <301000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301000
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
Thank you greatly @Mic92 @eclairevoyant 
For fixing the recent "spaces" bug in MediaWiki #298902 . I would like to note that the default MediaWiki administrator username is *implied*, but has yet to be made explicit.

## Proposal
Since there is no option to set the default administrator username, I propose to edit the documentation to make it *Explicit* that the default administrator username is "admin".

https://github.com/NixOS/nixpkgs/blob/526d051b128b82ae045a70e5ff1adf8e6dafa560/nixos/modules/services/web-apps/mediawiki.nix#L251

Changing from (ambiguous)
"for the admin user."

 Changing to (unambiguous)
"for the initial user \\"admin\\"."

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301000
