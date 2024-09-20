From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: include dart SDK builder by default
Date: Fri, 20 Sep 2024 20:15:09 +0000
Message-ID: <343337.c2364553210@nixpkgs.nixlore.dev>
In-Reply-To: <343337@nixpkgs.nixlore.dev>
References: <343337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343337#issuecomment-2364553210
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somewhat rhetorical question:
> Yes, but wouldn't that be covered by the linked code?

No, [this is where the SDK is actually handled](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix#L83-L96)
