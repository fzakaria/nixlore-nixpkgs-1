From: "gtebbutt" <gtebbutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia open: driver won't start after update `570.124.04`
Date: Sun, 16 Mar 2025 20:40:51 +0000
Message-ID: <387592.c2727637036@nixpkgs.nixlore.dev>
In-Reply-To: <387592@nixpkgs.nixlore.dev>
References: <387592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387592#issuecomment-2727637036
X-GitHub-Login: gtebbutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not OP, but I'm no longer getting the error I mentioned above, or any `dmesg` error I can see - I'm now using driver `570.124.04` on kernel `6.12.17` (clean install from `nixos-unstable` about a week ago). I'm also not getting any display output at all after the scroll of boot text, so there's definitely still something wrong on my install, though; same config was working fine using nixpkgs 24.11 on an older GPU. 

I'm using it for CUDA work, and running that over SSH seems fine even without the display working, so I haven't done any real debugging beyond that yet. Was planning to try reinstalling once NVIDIA release the next iteration of the driver.
