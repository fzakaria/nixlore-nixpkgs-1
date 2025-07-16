From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Wed, 16 Jul 2025 19:51:34 +0000
Message-ID: <420888.c3080080231@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3080080231
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still stuck on the branding code. My main concern is that I don't see it being needed unless we have a nixos-apple-silicon special brand, otherwise, it does not matter to users about the image displayed. We'll still have to maintain a asahi-kernel downstream so unless that changes and there's an exception made (not holding my breath for that) or asahi upstreams everything they need (many kernel cycles down the line), there's no sense for branding within this PR. 

Replacing the vendored fonts (which I took from the rpm spec) is more obviously needed.
