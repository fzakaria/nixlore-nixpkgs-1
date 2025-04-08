From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drawpile: Crash with Qt5, but not with Qt6
Date: Tue, 08 Apr 2025 16:00:37 +0000
Message-ID: <396876.c2786934334@nixpkgs.nixlore.dev>
In-Reply-To: <396876@nixpkgs.nixlore.dev>
References: <396876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396876#issuecomment-2786934334
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for investigating! Moving to qt6 is a great idea. I opened #397158.

> I tried using the regular cmake preset, but it was very slow to compile, and I don't know how to specify job count automatically for cmake when the configurePhase attribute is set in the derivation.

Rather than overriding `configurePhase`, if possible it's usually best to use `cmakeFlags` or similar.
