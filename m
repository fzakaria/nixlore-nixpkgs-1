From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numbat: 1.13.0 -> 1.14.0
Date: Sun, 27 Oct 2024 14:11:33 +0000
Message-ID: <351115.c2440039827@nixpkgs.nixlore.dev>
In-Reply-To: <351115@nixpkgs.nixlore.dev>
References: <351115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351115#issuecomment-2440039827
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the update commit still does the format. Please make commits do one logical step rather than two of which the second step is then revised in another commit.

One commit for the update (and only the update) and optionally one commit that does the reformat. The order doesn't matter, though it'd be slightly better if the reformat happened before the update.
