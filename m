From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Improve JDK infrastucture
Date: Mon, 14 Jul 2025 18:50:14 +0000
Message-ID: <313216.c3070617160@nixpkgs.nixlore.dev>
In-Reply-To: <313216@nixpkgs.nixlore.dev>
References: <313216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313216#issuecomment-3070617160
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea 2:

Create a JDK test module that could be used to perform basic testing on any of the JDK packages (e.g. openjdk, zulu, graalvm-ce, etc.) This would be an expansion and generalization of PR #421637 and similar existing tests. It could be called with metadata that describes whether a JDK package provides optional features (e.g. JavaFX or `jpackage`.) At a minimum it could simply invoke each tool in the JDK with a `--help` option  (e.g. `java`, `javac`, `jar`, `jlink`, `jpackage` etc.) It could also compile some simple Java examples.

Ultimately we might be able to port something link [Eclipse AQAvit™](https://adoptium.net/aqavit/) to Nixpkgs.

If there is interest, I will create an issue for this where we can continue discussion.
