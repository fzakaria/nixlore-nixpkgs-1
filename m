From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-alerts: remove
Date: Tue, 18 Jun 2024 15:13:20 +0000
Message-ID: <320594.c2176353194@nixpkgs.nixlore.dev>
In-Reply-To: <320594@nixpkgs.nixlore.dev>
References: <320594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320594#issuecomment-2176353194
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen Yeah this is an annoying situation. I use `consul-alerts` in production, and haven't found a great alternative to it yet.

It really is a shame, because conceptually the project is great and it's very useful for internal production monitoring.

I do not mind its removal from nixpkgs; in the worst case I'll vendor the derivation until I've found a good replacement.
