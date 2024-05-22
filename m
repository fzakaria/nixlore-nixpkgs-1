From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Wed, 22 May 2024 18:04:46 +0000
Message-ID: <306616.c2125442696@nixpkgs.nixlore.dev>
In-Reply-To: <306616@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#issuecomment-2125442696
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to add some `passthru.tests` to this? Like `testVersion` and perhaps something that builds and runs a trivial application, just to make sure `javac` and `java` do what they should.
