From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add support for upholds and upheldBy
Date: Sat, 10 Feb 2024 12:17:57 +0000
Message-ID: <287743.c1936993172@nixpkgs.nixlore.dev>
In-Reply-To: <287743@nixpkgs.nixlore.dev>
References: <287743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287743#issuecomment-1936993172
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add an entry to the 24.05 release notes? I think it's worthy of mentioning.

I don't know if we need a test for this. The code is basically the same as for `wants` and `requires` and looks very obviously correct to me.
