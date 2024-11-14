From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flashprint
Date: Thu, 14 Nov 2024 20:27:23 +0000
Message-ID: <348661.c2477347136@nixpkgs.nixlore.dev>
In-Reply-To: <348661@nixpkgs.nixlore.dev>
References: <348661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348661#issuecomment-2477347136
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This software has an unfree license, so builds aren't available in the nix binary cache. However, the site where the software is downloaded from only stores the most recent versions of Flashprint - currently 5.8.5, 5.8.6, and 5.8.7. As a result, the current version in stable cannot be downloaded.

It looks like the only way to ensure it is consistently available in stable would be to backport updates, or build from an alternative download.
