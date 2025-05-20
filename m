From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Tue, 20 May 2025 18:08:49 +0000
Message-ID: <404891.c2895378580@nixpkgs.nixlore.dev>
In-Reply-To: <404891@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#issuecomment-2895378580
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I've basically redone how config loading works now, by abusing the weird OpenCloud config loading system. Someone tell me this makes _any_ sense.
