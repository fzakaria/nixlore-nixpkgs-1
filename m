From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livekit-libwebrtc: fix builds on darwin
Date: Wed, 25 Dec 2024 22:52:10 +0000
Message-ID: <368147.c2562016714@nixpkgs.nixlore.dev>
In-Reply-To: <368147@nixpkgs.nixlore.dev>
References: <368147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368147#issuecomment-2562016714
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably worth mentioning why this fix is needed at all: recent merge of staging-next included LLVM 19 for darwin, which added a new default warning / error. This PR disables this new default warning again for libwebrtc.
