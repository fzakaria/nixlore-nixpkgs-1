From: "nils-van-zuijlen" <nils-van-zuijlen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Sun, 07 Jun 2026 18:47:55 +0000
Message-ID: <418848.c4643670969@nixpkgs.nixlore.dev>
In-Reply-To: <418848@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#issuecomment-4643670969
X-GitHub-Login: nils-van-zuijlen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, thank you all for this PR, I was waiting for this to be available.

I was able to build and try it with nixpkgs-review, without issues with what I tried (connecting to a StreamDeck, the OBS plugin, the stopwatch plugin, using variables, buttons and triggers).

The only things that I found are cosmetic:
- The built-in update checker is unhappy (that's quite normal) and shows a warning in the header
  https://github.com/user-attachments/assets/729b9062-823e-4f7b-a276-aaa6857732eb
- At the bottom, the version number shows a double v
  https://github.com/user-attachments/assets/ae0509d9-acfc-43f4-ac2b-b3bf578c1354

I do not think these are blockers, but I am quite new here so I leave it for you to decide.
