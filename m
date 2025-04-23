From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk(darwin): init at 21.0.4-b598.4; jetbrains.jcef(darwin): init at 867
Date: Wed, 23 Apr 2025 12:59:55 +0000
Message-ID: <398564.c2824221713@nixpkgs.nixlore.dev>
In-Reply-To: <398564@nixpkgs.nixlore.dev>
References: <398564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398564#issuecomment-2824221713
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that ofborg is blocked because of Xcode. 

https://logs.ofborg.org/?attempt_id=b42eac3d-c58b-4efd-a630-a5c641b2ee18&key=nixos%2Fnixpkgs.398564

I just saw [this](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/platform-notes.chapter.md?plain=1) and I'll try to use Apple SDK instead of the entire Xcode.
