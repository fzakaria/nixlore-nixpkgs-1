From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: 8u442-b06 -> 8u462-b08
Date: Tue, 13 May 2025 09:04:47 +0000
Message-ID: <406572.c2875641866@nixpkgs.nixlore.dev>
In-Reply-To: <406572@nixpkgs.nixlore.dev>
References: <406572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406572#issuecomment-2875641866
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.oracle.com/java/technologies/javase/8u451-relnotes.html

> [➜](https://www.oracle.com/java/technologies/javase/8u451-relnotes.html#JDK-8341994) Removal of JavaFX from Oracle JDK 8 (JDK-8341994 (not public))

> [As announced in 2020](https://blogs.oracle.com/java/post/java-client-roadmap-updates), support for JavaFX on JDK 8, the last commercially supported version of JavaFX from Oracle, ended in March 2025. JDK 8 update 451 is the first upgrade of JDK/JRE 8 without JavaFX. Oracle continues to develop and release JavaFX as stand-alone modules via the OpenJFX project for the latest versions of Java only. For more details see the [Java SE Spring 2024 Roadmap Update](https://blogs.oracle.com/java/post/java-se-spring-2024-roadmap-update). Please contact Oracle Sales if you have any additional needs.

Do we have any packages that depend on JavaFX in JDK 8? They would need to be updated.
