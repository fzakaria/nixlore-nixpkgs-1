From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Mon, 29 Jul 2024 16:16:30 +0000
Message-ID: <329764.rc1695508820@nixpkgs.nixlore.dev>
In-Reply-To: <329764@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1695508820
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sonar-scanner-cli/pin-default-maven-plugin-versions.patch b/pkgs/tools/security/sonar-scanner-cli/pin-default-maven-plugin-versions.patch

This patch isn't needed as the plugins are locked by the parent POM.

https://github.com/SonarSource/sonar-scanner-cli/pull/185#pullrequestreview-2204230281
