From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-grub: init at 1.0.0
Date: Wed, 05 Jun 2024 05:17:15 +0000
Message-ID: <316752.c2148874917@nixpkgs.nixlore.dev>
In-Reply-To: <316752@nixpkgs.nixlore.dev>
References: <316752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316752#issuecomment-2148874917
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The x86_64-linux and aarch64-linux build tests broke after I removed `${src}` and `rec`.

You also have to remove the leading `/` from the path.

Were you testing if it builds locally?
