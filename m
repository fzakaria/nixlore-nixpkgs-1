From: "rschulman" <rschulman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Thu, 03 Oct 2024 18:56:33 +0000
Message-ID: <289936.c2392111846@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2392111846
X-GitHub-Login: rschulman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, what is interesting is that if I look in the `~/.cache/flutter/nix-flutter-tools-gradle/` directory, it is clear that Android Studio is actually using that directory to build in. It just looks like its ALSO trying to use the nix store directory for something.
