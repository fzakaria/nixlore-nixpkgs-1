From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: fix cross builds
Date: Fri, 17 Jan 2025 10:58:27 +0000
Message-ID: <371477.c2598062522@nixpkgs.nixlore.dev>
In-Reply-To: <371477@nixpkgs.nixlore.dev>
References: <371477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371477#issuecomment-2598062522
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the java used by Gradle, we only need the `jar` tool from some JDK. And I think that `java` is already configured for the host, so it can't be used as-is.
