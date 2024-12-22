From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Sun, 22 Dec 2024 15:26:52 +0000
Message-ID: <362132.c2558492606@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2558492606
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So should we just delete domainname.service do you think? In that case, we wouldn't actually need either nettools or inetutils by default, and we could mirror Fedora and Arch in not including one but recommending inetutils.

I think it would be reasonable, yes. Though it should probably still be documented in the upcoming release notes.

@picnoir, what do you think?
