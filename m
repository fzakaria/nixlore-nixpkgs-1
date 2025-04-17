From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Thu, 17 Apr 2025 00:41:55 +0000
Message-ID: <399014.c2811346806@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2811346806
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with how other distributions do this, but what about architectures with less number of registers, most notably `i*86`? The tradeoffs would be *very different* there.

I wonder what Ubuntu/Fedora do with `i*86` multilib. Maybe this shouldn't be enabled for every platform, but with an opt-in/opt-out list?
