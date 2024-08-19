From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: don't inherit jitsi-meet's knownVulnerabilities
Date: Mon, 19 Aug 2024 14:05:03 +0000
Message-ID: <335753.c2296664712@nixpkgs.nixlore.dev>
In-Reply-To: <335753@nixpkgs.nixlore.dev>
References: <335753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335753#issuecomment-2296664712
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, okay. I reported the libolm stuff to Jitsi’s security email when I found it in `jitsi-meet` but ~~I haven’t yet received a reply~~ (I just missed it: they’ve confirmed a vodozemac migration is planned 4 hours ago). I couldn’t find any tracking issue for the server side of things, either. Thanks for the link to the blog post, but I guess nothing has happened in over two years.

I guess since it’s a server‐side thing we can just punt and say it’s not our problem here, but I wonder if the Element security team would like to know their users are still exposed to libolm after all…
