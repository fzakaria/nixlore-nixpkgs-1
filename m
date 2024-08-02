From: "JerrySM64" <JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 18:18:06 +0000
Message-ID: <330917.c2265911699@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265911699
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw I wasn't trying to imply that the Zen packages are abandoned, I wasn't sure what their status was but honestly I should've looked.

No no, don't worry. You're good! :)

> From my own testing it seems those custom kernels bring more problems than actual benefits

Also another thing I remembered just now: cachyos in general is a pretty hard topic to discuss. Because if we end up merging this now, I can assure you it won't take long until we're going to get issues like "Why is the standard cachyos kernel there, but not v3, v4, eevdf, bore-lto etc.?"
