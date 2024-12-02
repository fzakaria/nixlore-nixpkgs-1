From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatsabermodmanager: 0.0.5 -> 0.0.6
Date: Mon, 02 Dec 2024 18:56:29 +0000
Message-ID: <361128.c2512453283@nixpkgs.nixlore.dev>
In-Reply-To: <361128@nixpkgs.nixlore.dev>
References: <361128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361128#issuecomment-2512453283
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NovaViper sorry I missed the other PR.  I'm just using the v0.0.6 tag, so it's likely not fixed if you tested it there before.

I don't actually use this package, so I wasn't able to test it beyond just starting it.  This was useful to me because:

- it stops `fetch-deps` from breaking the package
- it doesn't require an insecure sdk to build
