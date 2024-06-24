From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abcl: fix visibility of CLASSPATH
Date: Mon, 24 Jun 2024 23:42:58 +0000
Message-ID: <321645.c2187640856@nixpkgs.nixlore.dev>
In-Reply-To: <321645@nixpkgs.nixlore.dev>
References: <321645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321645#issuecomment-2187640856
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an extra commit for you to cherry-pick into this if you're interested: https://github.com/hraban/nixpkgs/commit/6fcd4ba8f9d12890846fdb0de8526cd06ddd937c

It solves an unsightly error message on my end:

```
Failed to introspect virtual threading methods: java.lang.reflect.InaccessibleObjectException: Unable to make public java.lang.Thread java.lang.ThreadBuilders$VirtualThreadFactory.newThread(java.lang.Runnable) accessible: module java.base does not "opens java.lang" to unnamed module @13d4a554
```
