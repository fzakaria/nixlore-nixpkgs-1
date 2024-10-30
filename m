From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add wlr portal back with mkDefault
Date: Wed, 30 Oct 2024 20:12:05 +0000
Message-ID: <352193.c2448273939@nixpkgs.nixlore.dev>
In-Reply-To: <352193@nixpkgs.nixlore.dev>
References: <352193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352193#issuecomment-2448273939
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor The original PR has the context you are looking for. There is a linked bug in `x-d-p-gtk` and a reddit post. TL;DR

> Firefox supports the Wayland inhibit protocol, but it attempts to use the DBus interfaces first. However, the gtk portal has an issue where it returns success even though the wlr portal/sway doesn't have an implementation for the inhibit method,
