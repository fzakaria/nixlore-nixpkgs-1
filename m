From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-cosmic,cosmic-*: disable automatic updates
Date: Sat, 26 Apr 2025 10:48:52 +0000
Message-ID: <401861.c2832029824@nixpkgs.nixlore.dev>
In-Reply-To: <401861@nixpkgs.nixlore.dev>
References: <401861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401861#issuecomment-2832029824
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we manually opt in for automatic updates in every package:

That's a side effect of having an updateScript. Removing it would mean contributors can't run it themselves either, which makes updating packages manually faster.
