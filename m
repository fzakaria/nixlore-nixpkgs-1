From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potentially deprecate or change source for Duckstation due to License Change
Date: Sun, 15 Sep 2024 23:10:42 +0000
Message-ID: <341915.c2351826400@nixpkgs.nixlore.dev>
In-Reply-To: <341915@nixpkgs.nixlore.dev>
References: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915#issuecomment-2351826400
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about softwares like aegisub, that are BSD but link with GPL libs?

-----------

I would suggest something like a passthru that installs licenses in a dedicated directory, say `/nix/store/licenses/`, to not affect the current Nix Store.

I never asked, but how Guix deals with this?
