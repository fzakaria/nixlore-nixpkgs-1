From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Endless loading / service not responding after some usage
Date: Tue, 24 Jun 2025 13:03:03 +0000
Message-ID: <419274.c3000406679@nixpkgs.nixlore.dev>
In-Reply-To: <419274@nixpkgs.nixlore.dev>
References: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274#issuecomment-3000406679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are using sqlite, right? Can you try switching to postgres?

PS: Please don't post journalctl logs with -x, as the explanations there are pretty much useless.
