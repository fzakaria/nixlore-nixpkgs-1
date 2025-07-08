From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Tue, 08 Jul 2025 12:00:22 +0000
Message-ID: <421200.c3048636181@nixpkgs.nixlore.dev>
In-Reply-To: <421200@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#issuecomment-3048636181
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.

You need to wrap the program with jre.

Also I think we need stripJavaArchivesHook.

https://nixos.org/manual/nixpkgs/unstable/#sec-language-java
