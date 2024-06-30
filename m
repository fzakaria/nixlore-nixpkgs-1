From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mindustry
Date: Sun, 30 Jun 2024 22:40:07 +0000
Message-ID: <304185.c2198786961@nixpkgs.nixlore.dev>
In-Reply-To: <304185@nixpkgs.nixlore.dev>
References: <304185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304185#issuecomment-2198786961
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably a dupe of #278518

Did you verify that https://github.com/NixOS/nixpkgs/issues/278518 fixes it? The issue does seem to include some instructions for Gradle-based projects, but these seem to be only targeted at projects written in Groovy or Kotlin.

It can be worked around by updating the `archash=` line in `gradle.properties`.
