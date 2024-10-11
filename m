From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.ini: disable merging as list by default
Date: Fri, 11 Oct 2024 14:44:45 +0000
Message-ID: <346299.r2362985647@nixpkgs.nixlore.dev>
In-Reply-To: <346299@nixpkgs.nixlore.dev>
References: <346299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346299#pullrequestreview-2362985647
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok, thanks @MithicSpirit & @infinisil! I feel slightly nervous merging a breaking change like this, but I think it's the right move. 

It makes errors that used to be silent, loud, and matches the behaviour you'd expect from JSON lists.

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
