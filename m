From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Wed, 11 Sep 2024 06:32:50 +0000
Message-ID: <336646.c2342756744@nixpkgs.nixlore.dev>
In-Reply-To: <336646@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#issuecomment-2342756744
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux seems to fail due to multiple[ `narrowing conversion of '-1' from 'int' to 'char'` errors](https://stackoverflow.com/questions/31634962/narrowing-conversion-from-int-to-char-inside-for-legal-values-when-cro) in `/build/source/lib/scopehal/base64.cpp`. 

I sent a patch to upstream at https://github.com/ngscopeclient/scopehal/pull/888. We should maybe wait for an upstream fix.

---

On another note, x86 compilation is working great, and I am able to successfully build and run ngscopeclient, thanks!
