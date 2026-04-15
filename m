From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: use lsblk -npo PARTN to identify partition for sd-card expansion
Date: Wed, 15 Apr 2026 22:49:00 +0000
Message-ID: <390183.c4256185354@nixpkgs.nixlore.dev>
In-Reply-To: <390183@nixpkgs.nixlore.dev>
References: <390183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390183#issuecomment-4256185354
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had this same problem with a handheld with two SD slots -- this change resolved the expansion.
