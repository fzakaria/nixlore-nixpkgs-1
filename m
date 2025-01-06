From: "yfyf" <yfyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG] qt6.qtwebengine missing opus codecs
Date: Mon, 06 Jan 2025 16:52:17 +0000
Message-ID: <363604.c2573508406@nixpkgs.nixlore.dev>
In-Reply-To: <363604@nixpkgs.nixlore.dev>
References: <363604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363604#issuecomment-2573508406
X-GitHub-Login: yfyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wait I'm not even sure if opus worked before, but does mp3 work for you now?

Ah, I see, I thought this was a common issue across various codecs.

Currently:
- .mp3 works 
- .weba works
- .opus does not work
- .webm does not work

.opus definitely worked with Qt 6.7.3, can't say about mp3
