From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jextract_2023-11-27_(JDK_21)_=E2=86=92_22-j?= =?utf-8?q?extract+3-13_(2024/2/21)?=
Date: Sat, 23 Mar 2024 00:50:15 +0000
Message-ID: <293102.c2016239669@nixpkgs.nixlore.dev>
In-Reply-To: <293102@nixpkgs.nixlore.dev>
References: <293102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293102#issuecomment-2016239669
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some downstreams prefer to use a LTS version of JDK to develop their projects. For them, [we should] keep JDK 21's jextract

I agree.

But I also strongly encourage new projects to start with JDK 22 and existing projects to migrate as quickly as possible. Having to make sure "preview mode" is set in the compiler and at runtime can cause various problems with tools and the output of the latest `jextract` is significantly improved. In general, it's much better to be using a non-LTS JDK with a non-preview feature than and LTS JDK with a preview feature.

I migrated my project recently and wish I had migrated to JDK 22 much earlier.
