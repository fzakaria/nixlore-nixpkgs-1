From: "ekisu" <ekisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: add `openssl_1_1` dependency
Date: Wed, 17 Apr 2024 14:36:38 +0000
Message-ID: <304581.c2061415629@nixpkgs.nixlore.dev>
In-Reply-To: <304581@nixpkgs.nixlore.dev>
References: <304581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304581#issuecomment-2061415629
X-GitHub-Login: ekisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, unfortunately there seems to be no way of working around this dependency right now, and it does break quite a lot of KOReader's functionality. I've opened [an issue](https://github.com/koreader/koreader/issues/11686) upstream to see if there are plans to migrate to a supported OpenSSL version.
