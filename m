From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: 8.4 -> 8.5
Date: Thu, 30 Nov 2023 10:28:51 +0000
Message-ID: <271141.c1833488119@nixpkgs.nixlore.dev>
In-Reply-To: <271141@nixpkgs.nixlore.dev>
References: <271141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271141#issuecomment-1833488119
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mindustry fails to build on Java 21. Should I revert Gradle’s default Java version or add `gradle = gradle.override { java = openjdk17; };` to mindustry?
