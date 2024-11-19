From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: use new cargo fetcher
Date: Tue, 19 Nov 2024 12:44:37 +0000
Message-ID: <356862.c2485616265@nixpkgs.nixlore.dev>
In-Reply-To: <356862@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862#issuecomment-2485616265
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About nixfmt:

I can split the nixfmt commit into one.

About reduce:

The script was in https://github.com/Bot-wxt1221/cargo-rename. Anyone can reduce it.

About split into smaller PRs:

It won't make it more easier. We still need to recompile every package by hand or by nixpkgs-review in smaller PR.

I will provide any thing to reduce this PR.

@TomaSajt @JohnRTitor @emilazy
