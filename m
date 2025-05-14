From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sparodic Hang from nscd.
Date: Wed, 14 May 2025 12:59:11 +0000
Message-ID: <402693.c2880159645@nixpkgs.nixlore.dev>
In-Reply-To: <402693@nixpkgs.nixlore.dev>
References: <402693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402693#issuecomment-2880159645
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I wish I could figure out how to reproduce this reliability. It isn't as simple as network available or not available. It seems to be in states of transition such as when a VPN was connecting. But couldn't reliably trigger it. I also tried a few firewall rules to simulate it but couldn't get it to work. I had to try dozens of times to get it to reproduce.
