From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: 2025-04-02 -> 2025-07-21
Date: Fri, 27 Jun 2025 23:17:27 +0000
Message-ID: <406775.c3014602518@nixpkgs.nixlore.dev>
In-Reply-To: <406775@nixpkgs.nixlore.dev>
References: <406775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406775#issuecomment-3014602518
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Curious why we're using prebuilt binaries for this.

The build process for erlang-language-platform wants the user to build https://github.com/WhatsApp/eqwalizer, which requires sbt to build, and I couldn't get `sbt assemble` working because it wants to download dependencies (including sbt 1.6.1) over the network and I don't know enough about Scala or it's build to get those dependencies built locally.

Sorry about the broken update hashes, I didn't really realise I was doing it wrong. I'll put together an update script and hashes.json in line with other packages using them as an example.
