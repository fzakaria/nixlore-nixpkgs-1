From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Remove old / unused JDK derivations
Date: Mon, 11 Nov 2024 08:02:07 +0000
Message-ID: <313208.c2467473454@nixpkgs.nixlore.dev>
In-Reply-To: <313208@nixpkgs.nixlore.dev>
References: <313208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313208#issuecomment-2467473454
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mentioned my reasoning [here](https://github.com/NixOS/nixpkgs/pull/344544#issuecomment-2375841245). The short version is: if the build infra structure [locks down the jdk](https://docs.gradle.org/current/userguide/toolchains.html#sec:vendors), you can't use an alternative. Whether/Why the build infra *should* lock that down is an entirely different topic :shrug: .
