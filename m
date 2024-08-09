From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: wrap mailman cli to start as mailman user
Date: Fri, 09 Aug 2024 10:05:52 +0000
Message-ID: <332847.c2277604910@nixpkgs.nixlore.dev>
In-Reply-To: <332847@nixpkgs.nixlore.dev>
References: <332847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332847#issuecomment-2277604910
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about this — it's different to upstream works, and I'm not sure NixOS should make changes like that.  Also, sudo is not necessarily available.
