From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasional Mesa error that breaks graphical acceleration
Date: Tue, 30 Apr 2024 13:42:09 +0000
Message-ID: <307807.c2085367305@nixpkgs.nixlore.dev>
In-Reply-To: <307807@nixpkgs.nixlore.dev>
References: <307807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307807#issuecomment-2085367305
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are lots of open discussion threads around similar problems. You can also run e.g. into glibc mismatch between your SW and mesa drivers. So far the only reliable recommendation I know is not to combine different versions for these graphical apps (i.e. match nixpkgs commit for your booted NixOS and the app, or at least not too far like stable+unstable).

Often this isn't a option. LD_PRELOAD seems to be working well when stuff like this are an issue.
