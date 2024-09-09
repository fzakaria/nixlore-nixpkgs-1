From: "joseph-flinn" <joseph-flinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao-bin: init at 2.0.0
Date: Mon, 09 Sep 2024 17:10:07 +0000
Message-ID: <337814.c2338641373@nixpkgs.nixlore.dev>
In-Reply-To: <337814@nixpkgs.nixlore.dev>
References: <337814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337814#issuecomment-2338641373
X-GitHub-Login: joseph-flinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that makes sense. I have personally been using this patch since `openbao` not yet in nixpkgs, which runs a full local compilation which is too much on the smaller SBC disks.

I'll close this PR since the NixOS cache will eventually have the binaries once #334485 has been merged.
