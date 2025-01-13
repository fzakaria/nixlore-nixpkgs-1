From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lemminx: Update 0.27.0 -> 0.29.0 & Minor Refactor
Date: Mon, 13 Jan 2025 13:57:15 +0000
Message-ID: <368156.c2587174819@nixpkgs.nixlore.dev>
In-Reply-To: <368156@nixpkgs.nixlore.dev>
References: <368156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368156#issuecomment-2587174819
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I don't really understand what buildOffline = true; did here.

The offline build feature is there to mimic the general two step process of first downloading the dependencies and then running the maven build. See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/maven.section.md#offline-build-maven-offline-build
