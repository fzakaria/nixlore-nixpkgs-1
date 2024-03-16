From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix and simplify stylesheets for the manuals, fix nrd bug
Date: Sat, 16 Mar 2024 19:12:21 +0000
Message-ID: <295847.c2002093903@nixpkgs.nixlore.dev>
In-Reply-To: <295847@nixpkgs.nixlore.dev>
References: <295847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295847#issuecomment-2002093903
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to look into it for a fixed amount of time, but couldn't find what's causing that. When the browser has enough width, the scroll bar doesn't show up, but as I reduced the browser's width, I could reproduce this behaviour.

My guess is that there is some content in this page that is causing this behaviour, but I can't find the content because there is just too much there. I looked into ``` boxes that have long lines, but in those cases the ``` box has a scroll bar as expected, so I don't know how they could be contributing to this behaviour. It's possible there is some other element that I couldn't find.
