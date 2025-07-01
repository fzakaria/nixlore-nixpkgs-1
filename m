From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Tue, 01 Jul 2025 15:23:47 +0000
Message-ID: <421201.c3024505579@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3024505579
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are users going to know which attrs they're supposed to reference and which ones only exist to satisfy `weirdPackage123`?

If a user has a need for the attr, they'll use it. The only difference from today will be that there'll be an incentive to reuse existing overrides rather than adding more mostly-duplicated closure-bloating overrides that could have been unified.
