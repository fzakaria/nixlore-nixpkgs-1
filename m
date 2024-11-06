From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: satty segfaults after updating nixpkgs
Date: Wed, 06 Nov 2024 22:59:04 +0000
Message-ID: <354080.c2460963256@nixpkgs.nixlore.dev>
In-Reply-To: <354080@nixpkgs.nixlore.dev>
References: <354080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354080#issuecomment-2460963256
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm failing to reproduce this, running `cat test.png | nix run 'nixpkgs/4aa36568#satty' -- --filename -` on wayland/sway works for me with a testfile. Do you have any other configuration or can try a different image?
