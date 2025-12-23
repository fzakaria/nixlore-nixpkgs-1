From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 23 Dec 2025 18:17:43 +0000
Message-ID: <406725.c3687541167@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3687541167
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added flutter gui support to the package and removed the salt. Also to avoid rebuilding the cli twice, I've separated out the package into cli.nix and gui.nix. I had to patch their linux CMakeLists.txt to use pkgconfig to find the correct x11 path.

Tested and verified that both standalone package and module work as intended over openvpn and nordlynx.

https://github.com/user-attachments/assets/c8db9780-ae62-4529-ad36-c0052e5dea0f

I intend to work on incorporating meshnet next which I would start on Dec 26th. Hopefully not too difficult thanks to the [prior efforts](https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2972999340) of @dimkNevidimk!
