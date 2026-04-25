From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp3: not available on darwin platform
Date: Sat, 25 Apr 2026 21:49:44 +0000
Message-ID: <411189.c4320648609@nixpkgs.nixlore.dev>
In-Reply-To: <411189@nixpkgs.nixlore.dev>
References: <411189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411189#issuecomment-4320648609
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a shot and it works: #513484

I used an AI agent to automate the tedious task of iterating through long builds and errors.
Fixes to libraries are local for now to avoid mass rebuild, especially `librsvg`.

Looking forward to any feedback. I hope this helps unblocking the current situation at least 🙂
