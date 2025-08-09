From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.review-heatmap: init at 1.0.1
Date: Sat, 09 Aug 2025 14:44:34 +0000
Message-ID: <419034.c3171266986@nixpkgs.nixlore.dev>
In-Reply-To: <419034@nixpkgs.nixlore.dev>
References: <419034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419034#issuecomment-3171266986
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @phaer, could you please have a look at this PR? It's been open for a while, but it should be good to go.

If you'd like to test it, you can use:
```shellSession
nix-build -E 'with import ./. {}; anki.withAddons [ ankiAddons.review-heatmap ]' && ./result/bin/anki -b .anki
```
https://github.com/user-attachments/assets/6ef64431-6d96-46ab-9df8-1dd977d96f8a
