From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Fri, 10 Nov 2023 14:55:16 +0000
Message-ID: <266635.c1805887228@nixpkgs.nixlore.dev>
In-Reply-To: <266635@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#issuecomment-1805887228
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh neat!

I'm afraid I don't have access to our macs at work anymore (switched teams) which is where I usually tested the microdnf stuff.

Seems like the biuld logs at least on aarch64-darwin seem angry about:

`error: attribute 'tests' in selection path 'libdnf.passthru.tests' not found`

But I haven't had enough coffee yet to understand what that means :)
