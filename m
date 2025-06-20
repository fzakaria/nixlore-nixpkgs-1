From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Request] (optional?) patch to disable grabbing file associations in Wine
Date: Fri, 20 Jun 2025 21:21:55 +0000
Message-ID: <417972.c2992971078@nixpkgs.nixlore.dev>
In-Reply-To: <417972@nixpkgs.nixlore.dev>
References: <417972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417972#issuecomment-2992971078
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a wine maintainer, but I don't know if we should enforce our own preferences over upstream's defaults.

I can appreciate that, but at the same time Wine is very naughty about grabbing preferential file associations - Every time I make a new prefix I have to fix every file association on it grabs, even with my xdg preferences configured via Nix.
