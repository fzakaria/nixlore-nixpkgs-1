From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck-cli: fix missing `java.logging` module
Date: Mon, 21 Jul 2025 14:20:32 +0000
Message-ID: <423987.c3096991856@nixpkgs.nixlore.dev>
In-Reply-To: <423987@nixpkgs.nixlore.dev>
References: <423987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423987#issuecomment-3096991856
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going back to the specialized `jre` topic:

IMO, using a `jre` is fine: but, if you use many different java apps, all using their own specialized `jre`, you might start using more space than if you were to just use the whole `jdk` (or `jre` with all run-time modules) everywhere.

Though it's very unlikely that you're gonna need like 6 different java CLI tools at the same time....

Maybe we should provide a "`jre` with all run-time modules" in nixpkgs. WDYT?

(I mean, temurin has one, so why not provide an openjdk one too?)
