From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu: init at 22.1.0
Date: Mon, 30 Sep 2024 17:32:11 +0000
Message-ID: <345248.c2383780898@nixpkgs.nixlore.dev>
In-Reply-To: <345248@nixpkgs.nixlore.dev>
References: <345248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345248#issuecomment-2383780898
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason this is still failing for me with:

I've looked through dozens of packages and  tried dozens of fixes -- there's no commonality in making them work on darwin. The only thing that works for me is building without the sandbox.

Notice whether this builds for Darwin:

@ofBorg build wgpu
