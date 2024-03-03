From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Sun, 03 Mar 2024 17:00:42 +0000
Message-ID: <293034.c1975230382@nixpkgs.nixlore.dev>
In-Reply-To: <293034@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#issuecomment-1975230382
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like placeholder might be a better term than runtime substitution. Avoids other associations with runtime, such as language runtimes.
Nix itself also has placeholders, and the concept isn't unique to it, but considering that the idea is pretty much the same, I think it's good to use the same word for it.
The use case is different
- replace because output path isn't known yet
- replace because confidential value isn't known yet)

but the method is the same.
