From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ryujinx has been removed. Need to decide next steps.
Date: Sun, 06 Oct 2024 04:29:13 +0000
Message-ID: <345758.c2395289331@nixpkgs.nixlore.dev>
In-Reply-To: <345758@nixpkgs.nixlore.dev>
References: <345758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345758#issuecomment-2395289331
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While personally, I don't have a strong opinion on _what_ to do in these situations (remove, switch to mirror, do nothing), I do think that we should have a proper guideline with regards to what should happen in the case of a sudden upstream disappearing magic act.

In the meantime, I opened https://github.com/NixOS/nixpkgs/pull/346797 to mark Ryujinx as known vulnerable, to let users know what they're installing is not developed or maintained by upstream.
