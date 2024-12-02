From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Mon, 02 Dec 2024 03:27:20 +0000
Message-ID: <312887.r2471636780@nixpkgs.nixlore.dev>
In-Reply-To: <312887@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887#pullrequestreview-2471636780
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few preliminary comments. I think it would be awesome if this behavior was specified in a [JEP](https://openjdk.org/jeps/0) (specifically, what the subfolder inside `lib/jvm` should be named and what files it should contain), but that's out of the scope of this PR.

It would also be awesome if our Gradle/Maven/etc was patched or had a setup hook to support this out-of-the-box, but again, this is out-of-scope.

Additionally: Should we add this to other Java distributions?
