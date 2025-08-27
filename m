From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nethack: correctly pass arguments in wrapper, recover from crashes automatically, fix build in darwin sandbox
Date: Wed, 27 Aug 2025 02:54:51 +0000
Message-ID: <395586.c3226569909@nixpkgs.nixlore.dev>
In-Reply-To: <395586@nixpkgs.nixlore.dev>
References: <395586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395586#issuecomment-3226569909
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because NetHack's runtime directory is deleted after game exit, it is particularly important to preserve files after a crash to salvage game state, so I think it is wise to automatically run the `recover` utility (shipped with NetHack) to salvage a savefile.
