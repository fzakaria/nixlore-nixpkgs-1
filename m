From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink: set darwin badPlatforms
Date: Sat, 10 Feb 2024 23:24:16 +0000
Message-ID: <287801.c1937350682@nixpkgs.nixlore.dev>
In-Reply-To: <287801@nixpkgs.nixlore.dev>
References: <287801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287801#issuecomment-1937350682
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So how do you think the change will be solved? Keep a 1.7.0 with patch or completely cancel the support for darwin.

I don't understand. All I'm saying is that I got confused about the diff vs the commit message. (And it's logically doing two different things: fixing the build by removing outdated patch (for all platforms) and updating meta.platforms to re-allow unix - darwin.)
