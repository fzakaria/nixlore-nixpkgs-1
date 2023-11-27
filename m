From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add withLogTrace option
Date: Mon, 27 Nov 2023 22:17:24 +0000
Message-ID: <262952.c1828714085@nixpkgs.nixlore.dev>
In-Reply-To: <262952@nixpkgs.nixlore.dev>
References: <262952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262952#issuecomment-1828714085
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JulienMalka Ah, so `log_trace*` is like _even higher_ logging than debug. But it ordinarily is disabled not just at runtime, but code isn't even generated for this log level? In that case I think this makes perfect sense. Thanks :)

That is exactly that, yes
