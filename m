From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-preview: init at 0-unstable-2025-06-26
Date: Mon, 25 Aug 2025 10:00:14 +0000
Message-ID: <420244.c3219617985@nixpkgs.nixlore.dev>
In-Reply-To: <420244@nixpkgs.nixlore.dev>
References: <420244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420244#issuecomment-3219617985
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I read this correctly, it's a variant of the upstream example script in [junegunn/fzf@master/bin/fzf-preview.sh](https://github.com/junegunn/fzf/blob/master/bin/fzf-preview.sh?rgh-link-date=2025-08-24T19%3A17%3A53Z) with more tools to preview added?

@phaer Yes, it is a variant of the upstream example script, with the goal of adding as many preview options as possible.

> how we know how widely it's used?

I can’t provide exact numbers, but I have seen the need and use for this and similar type of scripts on multiple occasions. Also, this was my first contribution to `nixpkgs`, so I thought starting with a script would be a good way to understand the contribution process.

~~We could run a poll to decide whether it’s appropriate to add it.~~
