From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.CopilotChat-nvim: add tiktoken dependency
Date: Sun, 18 May 2025 19:40:03 +0000
Message-ID: <408473.c2889171870@nixpkgs.nixlore.dev>
In-Reply-To: <408473@nixpkgs.nixlore.dev>
References: <408473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408473#issuecomment-2889171870
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Okay, the question. Does this plugin work without tiktoken?
> 
> Yes, it does. As I mentioned previously:
> 
> > But it is definitely not required, so I am fine keeping it as is.

We can probably just include it as a convenience downstream.
