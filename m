From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Thu, 30 May 2024 09:18:22 +0000
Message-ID: <306616.c2139126505@nixpkgs.nixlore.dev>
In-Reply-To: <306616@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#issuecomment-2139126505
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What can I do to move forward this PR? I'm open to removing the formatting, remove the test, or other elements if it would help with the review process.

My only sticking point is that I believe the update script should remain in Java (or any JDK language) to leverage the [Runtime.Version](https://docs.oracle.com/en/java/javase/22/docs/api/java.base/java/lang/Runtime.Version.html) utilities.

cc @SuperSandro2000 @raboof
