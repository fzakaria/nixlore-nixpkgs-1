From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_24: init at 24.0.2
Date: Wed, 16 Jul 2025 17:45:45 +0000
Message-ID: <423224.c3079628783@nixpkgs.nixlore.dev>
In-Reply-To: <423224@nixpkgs.nixlore.dev>
References: <423224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423224#issuecomment-3079628783
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes LGTM. I built and installed on aarch64-darwin and did test builds of two Java projects.
> 
> I have one question though: Why "24" and not "24.0.2" which is the latest GraalVM Oracle build?

Only the older releases have a stable archive download link, I believe. I see 24.0.1 in the archive

https://www.oracle.com/java/technologies/javase/graalvm-jdk24-archive-downloads.html

As of now, 24.0.2 is available here: https://www.oracle.com/java/technologies/downloads/?er=221886

But the full download link is not stable, they update it in place AFAIK https://download.oracle.com/java/24/latest/jdk-24_linux-x64_bin.tar.gz
