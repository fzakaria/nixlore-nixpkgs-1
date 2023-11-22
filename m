From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd-ui: 0.2 -> 0.4
Date: Wed, 22 Nov 2023 16:05:03 +0000
Message-ID: <269199.c1823052151@nixpkgs.nixlore.dev>
In-Reply-To: <269199@nixpkgs.nixlore.dev>
References: <269199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269199#issuecomment-1823052151
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see! :) Yes, it had crossed my mind that the current test is not great, I've added a selenium test for a bit more rigour here :)

I gave the test a spin against the old 0.2 package and it fails (as it should), but passes with this new update :) 

Thanks for the nudge!
