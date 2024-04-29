From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtaudio_6: init at 6.0.1
Date: Mon, 29 Apr 2024 14:03:47 +0000
Message-ID: <306946.c2082846422@nixpkgs.nixlore.dev>
In-Reply-To: <306946@nixpkgs.nixlore.dev>
References: <306946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306946#issuecomment-2082846422
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also looks like bambootracker fails on darwin

This is `bambootracker-qt6` specific, and already failing on Hydra: https://hydra.nixos.org/eval/1805974?filter=bambootracker&compare=1805969. Do you think fixing that here would be relevant enough, to show that `rtaudio_6` works everywhere? Otherwise I'd handle this along with any other failures of my packages during ZHF.
