From: "bubblepipe" <bubblepipe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] longcat: init at 0.0.12
Date: Fri, 21 Feb 2025 11:08:45 +0000
Message-ID: <380813.c2674264021@nixpkgs.nixlore.dev>
In-Reply-To: <380813@nixpkgs.nixlore.dev>
References: <380813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380813#issuecomment-2674264021
X-GitHub-Login: bubblepipe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Small changes.
> 
> Side note: I usually encourage all packages to be added, but legit what is the point in this? We don't need a package that just prints a picture of a cat to the terminal. That's what xdg-open is for. Unless I am misunderstanding something, I don't see a reason for this to be accepted.

Two points in favor of this package:

1. It can compose a cat picture of arbitrary length, which isn't something xdg-open handles.
2. It is similar to the `sl` package, which prints a train ASCII animation. It's fun and harmless.
