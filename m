From: "vytskalt" <vytskalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.openai-whisper: remove unused runtime dependencies
Date: Tue, 23 Apr 2024 07:15:37 +0000
Message-ID: <305813.c2071595231@nixpkgs.nixlore.dev>
In-Reply-To: <305813@nixpkgs.nixlore.dev>
References: <305813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305813#issuecomment-2071595231
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am however confused by why `transformers` was even there in the first place as afaik it has nothing to do with original Whisper. Maybe there is some specific reason. Pinging maintainer on this @mweinelt
