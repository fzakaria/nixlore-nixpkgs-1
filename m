From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Sat, 03 Aug 2024 21:07:40 +0000
Message-ID: <331795.c2267150600@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2267150600
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand, if you had to explicitly write `nativeBuildInputs = [ cmake make ];` to get the worse thing, I wouldn’t mind. We’re already giving preferential treatment to one output format; it’s just the wrong one, because of historical baggage.
