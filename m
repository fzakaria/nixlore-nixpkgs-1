From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: budgie-systemmonitor-applet
Date: Sat, 04 Jan 2025 00:00:40 +0000
Message-ID: <322398.c2569947007@nixpkgs.nixlore.dev>
In-Reply-To: <322398@nixpkgs.nixlore.dev>
References: <322398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322398#issuecomment-2569947007
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you perhaps know what is wrong?

You probably ran into a path upstream had hardcoded to /usr/share. I've submitted a patch for it upstream [here](https://github.com/prateekmedia/budgie-systemmonitor-applet/pull/3) and included it in the PR above
