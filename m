From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php84: init at 8.4.0alpha1
Date: Sat, 06 Jul 2024 22:54:52 +0000
Message-ID: <324831.c2212035366@nixpkgs.nixlore.dev>
In-Reply-To: <324831@nixpkgs.nixlore.dev>
References: <324831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324831#issuecomment-2212035366
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What should we do here?

I will go to sleep now ;-) 

But to be serious, this seems like a timing problem inside the test-suite: the one test only started to fail after you disabled the other one.
Hence, it probably makes sense to see what happens if you also skip this test and report the problem upstream.
