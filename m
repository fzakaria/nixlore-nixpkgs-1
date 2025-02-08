From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Sat, 08 Feb 2025 23:55:43 +0000
Message-ID: <377863.c2645987840@nixpkgs.nixlore.dev>
In-Reply-To: <377863@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#issuecomment-2645987840
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed locally that the build issue for Thunderbird is fixed on staging branch, [probably](https://bugzilla.mozilla.org/show_bug.cgi?id=1943324) after rustc bump to `1.84.1`. We can ignore it for now.
