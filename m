From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm: add top-level attribute
Date: Thu, 06 Jun 2024 12:55:08 +0000
Message-ID: <306796.c2152359603@nixpkgs.nixlore.dev>
In-Reply-To: <306796@nixpkgs.nixlore.dev>
References: <306796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306796#issuecomment-2152359603
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I think this PR is unecessary. nodejs itself already contains npm and we can just use that.

But that's what the thread in [the other PR](https://github.com/NixOS/nixpkgs/pull/245993) is about? The closure size becomes smaller if you don't need the entirety of nodejs and it becomes easier to maintain. So this PR still seems useful, I guess?
