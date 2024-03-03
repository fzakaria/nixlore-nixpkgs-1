From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mesa: reword expression
Date: Sun, 03 Mar 2024 13:31:23 +0000
Message-ID: <286071.c1975165698@nixpkgs.nixlore.dev>
In-Reply-To: <286071@nixpkgs.nixlore.dev>
References: <286071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286071#issuecomment-1975165698
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Yes, unless you mean `lib.optionals F [ C ]` in which case no.
2. Meson accepts both ways, if this is what's causing the rebuilds, maybe we can split the change into one part that doesn't cause rebuilds and another part that actually does? Because most changes here should not need to be a rebuild, and it'll be easier to review the interesting parts if they're separated out.
