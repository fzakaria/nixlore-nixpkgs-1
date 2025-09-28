From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-caffeine: init at 2025-09-29
Date: Sun, 28 Sep 2025 17:43:42 +0000
Message-ID: <418845.c3343967897@nixpkgs.nixlore.dev>
In-Reply-To: <418845@nixpkgs.nixlore.dev>
References: <418845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418845#issuecomment-3343967897
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kind of an odd looking error...

Not really, it is actually pretty common while packaging COSMIC applets, it is caused by a crate having duplicates in the `Cargo.lock`, which `fetchCargoVendor` does not handle right now (#387337). I sent a patch upstream to fix it (tropicbliss/cosmic-ext-applet-caffeine#13)
