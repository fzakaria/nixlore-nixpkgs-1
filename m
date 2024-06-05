From: "mimvoid" <mimvoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-grub: init at 1.0.0
Date: Wed, 05 Jun 2024 03:19:21 +0000
Message-ID: <316752.c2148779323@nixpkgs.nixlore.dev>
In-Reply-To: <316752@nixpkgs.nixlore.dev>
References: <316752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316752#issuecomment-2148779323
X-GitHub-Login: mimvoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux and aarch64-linux build tests broke after I removed `${src}` and `rec`.
