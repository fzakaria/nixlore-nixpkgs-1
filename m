From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: permit system-level config
Date: Tue, 22 Apr 2025 21:06:44 +0000
Message-ID: <397410.c2822485376@nixpkgs.nixlore.dev>
In-Reply-To: <397410@nixpkgs.nixlore.dev>
References: <397410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397410#issuecomment-2822485376
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, why nobody is answering...

I just tested it and it looks good to me.
No build issues et cetera and it works like expected:
With this pr `/etc/mpv/config` gets read, without it doesn't.
