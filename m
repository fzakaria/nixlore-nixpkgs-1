From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.48.9 -> 0.49.6
Date: Sun, 04 May 2025 21:11:32 +0000
Message-ID: <401864.c2849419122@nixpkgs.nixlore.dev>
In-Reply-To: <401864@nixpkgs.nixlore.dev>
References: <401864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401864#issuecomment-2849419122
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, that's not a very discoverable solution. Maybe the wrapper should detect the situation and print a message?
> 
> Did this get reported upstream?

I'll be honest: I don't really have the time or inclination for troubleshooting the various combinations of {x11,wayland} * numerous platforms * each Cursor build. I don't even use Cursor in production -- I found it underwhelming in earlier iterations and frequently broken in later ones.

You're welcome to discuss your needs on the Cursor forum. You're also welcome to come on board as a maintainer and take this disastrous platform off my hands.
