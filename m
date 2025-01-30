From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Thu, 30 Jan 2025 18:44:38 +0000
Message-ID: <375730.c2625298555@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2625298555
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem @MarkRijckenberg 

You can put `sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=` as a placeholder for them, then let the nixos-rebuild fail. the log will report what the correct sha256 is, and you just use the one it gives. I did that for each one, open = false, open = true, and for nvidiaSettings = true
