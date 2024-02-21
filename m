From: "nafiz1001" <nafiz1001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: 202206021410 -> 202312181441
Date: Wed, 21 Feb 2024 12:19:55 +0000
Message-ID: <286421.c1956531407@nixpkgs.nixlore.dev>
In-Reply-To: <286421@nixpkgs.nixlore.dev>
References: <286421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286421#issuecomment-1956531407
X-GitHub-Login: nafiz1001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also can't reproduce the dependency on npm: I've tried using nix-store --query to list the dependencies recursively, and I don't see npm or node anywhere. Can you give me more information on what you're doing and what the error message is?

Tbh, I was about to delete that post but since you responded, I'll clarify. I basically performed a recursive grep over /nix/store to find any reference to npm-10.2.3, and squeak-cog-spur happened to show up coincidentally. That might not have been the correct approach.
