From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jextract_unstable-2024-03-13_=E2=86=92_=3F?= =?utf-8?q?=3F_(Something_JDK_23_compatible)?=
Date: Mon, 11 Nov 2024 21:59:56 +0000
Message-ID: <354591.c2469141326@nixpkgs.nixlore.dev>
In-Reply-To: <354591@nixpkgs.nixlore.dev>
References: <354591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354591#issuecomment-2469141326
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a [comment](https://github.com/NixOS/nixpkgs/pull/344544#discussion_r1837218080) over on PR #344544, @emilazy says:

> Edit: It looks like they just released an early access build a few days ago that they claim has Java 23 compatibility. Perhaps a version bump is all it would take now.

She points at this [email](https://mail.openjdk.org/pipermail/jextract-dev/2024-September/001948.html) on the `jextract-dev` list and she also says:

> claims that jextract should basically “just work” with JDK 23. That was unfortunately not my experience.

I think what they mean by "just work" is if you use the JDK 22-based build of `jextract` it will work with JDK 23, not that you can build the latest commit of `jextract` with JDK 23.
