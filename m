From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: build from source
Date: Sun, 16 Jun 2024 00:16:05 +0000
Message-ID: <319579.c2170984962@nixpkgs.nixlore.dev>
In-Reply-To: <319579@nixpkgs.nixlore.dev>
References: <319579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319579#issuecomment-2170984962
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came up with something that builds, however I encountered some v8 ABI incompatibility issues between node and electron, which causes it to crash on launch. I've encountered similar issues when trying to package `arduino-ide` from source, but I gave up in that case.
I'll experiment a bit more.
