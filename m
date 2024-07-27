From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remind: 05.00.01 -> 05.00.02
Date: Sat, 27 Jul 2024 17:27:07 +0000
Message-ID: <330300.c2254206708@nixpkgs.nixlore.dev>
In-Reply-To: <330300@nixpkgs.nixlore.dev>
References: <330300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330300#issuecomment-2254206708
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick grep shows 30 occurrences of `withGui`, 19 of `withGUI`, 12 of `enableGui`, 9 of `enableGUI`. For this PR I'd like to stick with what the majority of other packages are using, unless there is clear, documented guidance on how this kind of parameter should be named.
