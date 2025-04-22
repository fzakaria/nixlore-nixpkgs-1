From: "computerdane" <computerdane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atf
Date: Tue, 22 Apr 2025 23:55:49 +0000
Message-ID: <399767.c2822737729@nixpkgs.nixlore.dev>
In-Reply-To: <399767@nixpkgs.nixlore.dev>
References: <399767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399767#issuecomment-2822737729
X-GitHub-Login: computerdane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a lot of things before it finally just worked, but I think the issue was something with my `/etc/nix/nix.conf`. I think I had `experimental-features = ca-derivations` set or something like that. Try disabling `ca-derivations` and see if it works. I'm going to keep digging through my commit & command history to see if I can find how I fixed it. I should have posted what I did 🤦‍♂️ classic mistake
