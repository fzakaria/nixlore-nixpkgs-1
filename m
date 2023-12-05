From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: add qemu as runtime dependency on macOS
Date: Tue, 05 Dec 2023 23:47:30 +0000
Message-ID: <272354.c1841810342@nixpkgs.nixlore.dev>
In-Reply-To: <272354@nixpkgs.nixlore.dev>
References: <272354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272354#issuecomment-1841810342
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq had written such comment in the podman package:

`# do not add qemu to this wrapper, store paths get written to the podman vm config and break when GCed`

https://github.com/NixOS/nixpkgs/commit/48642c634e51b949d3ea01f09c28c83f9aa824d9#diff-e9abaf0b11bcba1f41344004fb7cec8941d995fc78a6b883079f9ea6715c0973R36

If qemu is excluded from this package by purpose, then it should be considered as feature instead of bug?
