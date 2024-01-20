From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixops_plugged: attrset of nixops builds, with varying plugin sets included
Date: Sat, 20 Jan 2024 10:58:04 +0000
Message-ID: <281883.c1902064969@nixpkgs.nixlore.dev>
In-Reply-To: <281883@nixpkgs.nixlore.dev>
References: <281883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281883#issuecomment-1902064969
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a fair point about dependencies, I suppose. I don't like the idea of giving up on fixing such plugins, but that's besides the point.

Putting that aside, I don't like any of these packages really. `full` is similarly anti-modular compared to the other variations. I think we should encourage users to compose their own nixops package from the plugins, even if they're only using one.

Could we make the composition more convenient? I think `withPlugins` is already pretty good. Maybe it just needs documentation.
