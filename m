From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.18.0 -> 20.18.1
Date: Wed, 20 Nov 2024 21:25:16 +0000
Message-ID: <357609.c2489571315@nixpkgs.nixlore.dev>
In-Reply-To: <357609@nixpkgs.nixlore.dev>
References: <357609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357609#issuecomment-2489571315
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Zlib error is still there on `aarch64-darwin` with the patch removed. I assume that the Zlib → V8 → Node cycle hasn’t picked it up yet.
