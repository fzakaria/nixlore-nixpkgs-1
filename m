From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glsl_analyzer: fix on x86_64-darwin
Date: Mon, 25 Nov 2024 03:35:54 +0000
Message-ID: <356886.c2496609176@nixpkgs.nixlore.dev>
In-Reply-To: <356886@nixpkgs.nixlore.dev>
References: <356886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356886#issuecomment-2496609176
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this will break the build on Linux; it needs conditionalizing.
