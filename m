From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Sun, 13 Apr 2025 13:44:45 +0000
Message-ID: <394620.c2799959223@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2799959223
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had time to go through this and try @Liamolucko’s low-tech solution on nyan and chirp — turns out they’re actually reproducible. I did hit an error when testing with libvirt, but I’ll move the conversation there once I’ve figured out what’s going on.

I'll update the overarching issue with Liam's findings/solution
