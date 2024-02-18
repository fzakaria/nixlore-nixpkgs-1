From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Sun, 18 Feb 2024 19:35:11 +0000
Message-ID: <289108.c1951424277@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1951424277
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building different configurations of llama.cpp not too long ago and annoyingly, at least for some of the hardware acceleration options that I tried, it falls back to building the slow version if it does not detect what's required for the specific configured method of hardware acceleration. I would expect this to be a real pain to get to work in the build sandbox.
