From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init lists.uniqueStrings
Date: Wed, 13 Nov 2024 11:46:45 +0000
Message-ID: <355616.r2432861153@nixpkgs.nixlore.dev>
In-Reply-To: <355616@nixpkgs.nixlore.dev>
References: <355616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355616#pullrequestreview-2432861153
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs tests, e.g. in `lib/tests/misc.nix`

It would be nice to support strings with context, but you can choose to document this limitation for the time being.

Maybe put a shout-out to `attrsOf bool` which makes sets of strings overridable. Underrated, but perhaps off topic, so at your discretion.
