From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ruffle: remove unneeded dependencies
Date: Sat, 31 May 2025 17:39:03 +0000
Message-ID: <412725.c2925491876@nixpkgs.nixlore.dev>
In-Reply-To: <412725@nixpkgs.nixlore.dev>
References: <412725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412725#issuecomment-2925491876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a backport label because it reduces the derivation size considerably (removing gtk3 toolkit and its dependencies) as well as adds the missing C++ runtime dependency explicitly which is required and might reduce compatibility with some titles. 

I didn't add a backport label before since I didn't know how critical the g++ runtime would be at the time when I made the original PR.
