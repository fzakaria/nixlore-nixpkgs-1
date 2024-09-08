From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Entire ente.io stack
Date: Sun, 08 Sep 2024 09:19:52 +0000
Message-ID: <292641.c2336612418@nixpkgs.nixlore.dev>
In-Reply-To: <292641@nixpkgs.nixlore.dev>
References: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641#issuecomment-2336612418
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't sure what to name it, maybe we can also add an alias.

I'm fine with both and can review a PR if you open one.

Maybe it would also make sense to put client and server together like other packages do and use a common src. Currently it is possible for their respective source to diverge if one is updated and the other is not
