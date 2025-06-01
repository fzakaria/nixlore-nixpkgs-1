From: "maximoffua" <maximoffua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Sun, 01 Jun 2025 20:09:58 +0000
Message-ID: <395096.c2927810156@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2927810156
X-GitHub-Login: maximoffua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @hacker1024 for the work on the patch! And one more thanks for sharing the experience on tracing the issue. I was helpless in my trials to find the way of manipulating Gradle launch. With the help of `inotifywatch` I have found that Gradle writes files into `flutter_tools/gradle/.gradle`, but I couldn't do more than that. 

Gradle docs feel like a Latin language: you see familiar words, but they don't help to get the sense.
