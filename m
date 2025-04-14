From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extraPolicies` doesn't work on firefox-devedition-bin
Date: Mon, 14 Apr 2025 16:41:55 +0000
Message-ID: <265779.c2802286083@nixpkgs.nixlore.dev>
In-Reply-To: <265779@nixpkgs.nixlore.dev>
References: <265779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265779#issuecomment-2802286083
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, `firefox-bin` reads the policy from wrapped path, doesn't it? If so, we should change the file destination based on the version.

That sounds a bit hacky. I'm wondering why that happens in the first place.
Are there any differences between `firefox-devedition-bin` and `firefox-bin` (apart from the source ofc)?
