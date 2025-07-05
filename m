From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: remove bundled jre on darwin
Date: Sat, 05 Jul 2025 06:41:37 +0000
Message-ID: <421252.c3038299746@nixpkgs.nixlore.dev>
In-Reply-To: <421252@nixpkgs.nixlore.dev>
References: <421252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421252#issuecomment-3038299746
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it on x86_64_darwin. The application runs from $out/bin, but the .app bundle doesn't run for me. Maybe something related to code signing.

At the very least, I can see that the application loads when launched from the terminal. I poked around for a minute and it seems like it's working properly.
