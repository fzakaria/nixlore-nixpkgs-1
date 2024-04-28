From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sun, 28 Apr 2024 11:52:01 +0000
Message-ID: <292468.c2081447417@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081447417
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion is: just make sure the file is warning-free for `escaping-with` (lsp diagnostics). That is, you can use `with ...` in very deep level like `with pkgs;`. But not use it as a top-level `with lib;` because it may shadow things.
