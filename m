From: "utkarshgupta137" <utkarshgupta137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use fingerprint for reader `10a5:9800`
Date: Thu, 27 Feb 2025 16:12:19 +0000
Message-ID: <324624.c2688434747@nixpkgs.nixlore.dev>
In-Reply-To: <324624@nixpkgs.nixlore.dev>
References: <324624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324624#issuecomment-2688434747
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've switched back from Windows to NixOS & I can confirm that this driver continues to work for me on Lenovo Legion 16ARHA7: https://github.com/utkarshgupta137/nix-config/blob/main/hosts/nixos/hardware-configuration.nix#L57-L63.
I'm no driver expert, but this driver worked for me on my device. I'm afraid I can't help you in fixing this driver for your device. If you're able to figure out how to get it working outside nix, then I maybe able to assist you in writing a corresponding nix file.
