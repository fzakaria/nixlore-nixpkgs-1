From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama 0.1.31 -> 0.1.33
Date: Sat, 18 May 2024 07:34:02 +0000
Message-ID: <309330.c2118678635@nixpkgs.nixlore.dev>
In-Reply-To: <309330@nixpkgs.nixlore.dev>
References: <309330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309330#issuecomment-2118678635
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've finally managed to figure out how to get the rocm build to work for me, all thanks to you @volfyd!
I couldn't have done it without your help; I was stuck, and had entirely given up on getting ollama to work right with rocm.

I've created pr #312608 for further testing and discussion. If all goes well (rocm works correctly for others and no further issues are found), I want to merge it as soon as the next stable nixos version is released.
