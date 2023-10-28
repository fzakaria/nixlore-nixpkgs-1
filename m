From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: Generate Dart wrapper with symlinkJoin
Date: Sat, 28 Oct 2023 11:23:02 +0000
Message-ID: <263939.c1783783213@nixpkgs.nixlore.dev>
In-Reply-To: <263939@nixpkgs.nixlore.dev>
References: <263939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263939#issuecomment-1783783213
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/d6ada5d880ebdd9ff0a752a4ab4f07231f368fd6/pkgs/build-support/flutter/default.nix#L23
> 
> Is this line still needed?

Yep, otherwise Flutter would not be available when the `sdkSetupScript` and `pubGetScript` portions run.
