From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Thu, 21 Aug 2025 06:53:44 +0000
Message-ID: <421047.c3209239587@nixpkgs.nixlore.dev>
In-Reply-To: <421047@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#issuecomment-3209239587
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see, the checkbox is only on desktop. :facepalm: 

In any case, builds and works.

```
$ ./results/gradle_9-x86_64-linux/bin/gradle 

Welcome to Gradle 9.0.0!

Here are the highlights of this release:
 - Configuration Cache is the recommended execution mode
 - Gradle requires JVM 17 or higher to run
 - Build scripts use Kotlin 2.2 and Groovy 4.0
 - Improved Kotlin DSL script compilation avoidance

For more details see https://docs.gradle.org/9.0.0/release-notes.html
```
