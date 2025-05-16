From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-bin(x86_64-linux; aarch64-linux; darwin): 7.52.0 -> 7.55.0
Date: Fri, 16 May 2025 13:47:27 +0000
Message-ID: <403255.c2886779092@nixpkgs.nixlore.dev>
In-Reply-To: <403255@nixpkgs.nixlore.dev>
References: <403255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403255#issuecomment-2886779092
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the darwin update script so it no longer fails and now gives the proper hash.
I'm not sure if using `sed` is the best way to do this, though.
