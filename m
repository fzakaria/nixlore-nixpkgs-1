From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize on specific JDK Versions
Date: Tue, 28 May 2024 07:17:17 +0000
Message-ID: <313211.c2134508872@nixpkgs.nixlore.dev>
In-Reply-To: <313211@nixpkgs.nixlore.dev>
References: <313211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313211#issuecomment-2134508872
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could be addressed by creating `jdk_latest` and `jdk_latest_lts` aliases, and let packages that don't need a specific version use those, so that it's clear they want to remain on (either definition of) the latest.

What would be the difference between `jdk` and `jdk_latest`?
