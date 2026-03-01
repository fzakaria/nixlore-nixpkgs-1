From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Sun, 01 Mar 2026 15:55:08 +0000
Message-ID: <364094.c3980340560@nixpkgs.nixlore.dev>
In-Reply-To: <364094@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#issuecomment-3980340560
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A package started failing after this PR. See: https://github.com/NixOS/nixpkgs/issues/495521
Seems like for some reason, ant is failing to find javac in jdk8 because for some reason unknown to me, it's saying that JAVA_HOME is set to jre8 which doesn't contain javac.

I checked JAVA_HOME and it's set to jdk8 before the call to ant, so IDK what's going on.
