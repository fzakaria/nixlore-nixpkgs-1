From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Sat, 29 Nov 2025 06:34:32 +0000
Message-ID: <402297.c3591045735@nixpkgs.nixlore.dev>
In-Reply-To: <402297@nixpkgs.nixlore.dev>
References: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-3591045735
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update here, we've mostly solved this in unstable with #449037. We now just use the normal Gradle wrapper (gradlew) that everyone expects Gradle to use, which takes GRADLE_OPTS.
