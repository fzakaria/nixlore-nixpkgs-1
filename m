From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Thu, 22 Aug 2024 01:56:41 +0000
Message-ID: <296468.c2303529442@nixpkgs.nixlore.dev>
In-Reply-To: <296468@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#issuecomment-2303529442
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      How can I easily allow btop to have amd gpu support?

It's already there, it's just `btop.override { rocmSupport = true; }`. There's little point in adding an extra attribute for this
