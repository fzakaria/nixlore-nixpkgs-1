From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add withLogTrace option
Date: Mon, 27 Nov 2023 22:16:39 +0000
Message-ID: <262952.r1751494312@nixpkgs.nixlore.dev>
In-Reply-To: <262952@nixpkgs.nixlore.dev>
References: <262952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262952#pullrequestreview-1751494312
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@JulienMalka Ah, so `log_trace*` is like *even higher* logging than debug. But it ordinarily is disabled not just at runtime, but code isn't even generated for this log level? In that case I think this makes perfect sense. Thanks :)

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
