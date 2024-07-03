From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: do not confuse isStatic with hasSharedLibraries
Date: Wed, 03 Jul 2024 16:28:55 +0000
Message-ID: <324058.c2206752646@nixpkgs.nixlore.dev>
In-Reply-To: <324058@nixpkgs.nixlore.dev>
References: <324058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324058#issuecomment-2206752646
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hasSharedLibraries` sounds like a property of a package, rather than a property of the platform. Would `hasDynamicLinker` be better?
(again, not an expert, so use your own judgement)
