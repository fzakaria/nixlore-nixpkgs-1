From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fex: target ARMv8.4-a
Date: Sat, 31 May 2025 08:20:50 +0000
Message-ID: <376845.c2924663019@nixpkgs.nixlore.dev>
In-Reply-To: <376845@nixpkgs.nixlore.dev>
References: <376845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376845#issuecomment-2924663019
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat misleadingly, the FEX issue tracker isn't a settled roadmap but more of an idea pool here. It looks more likely that we'll target something like ARMv8.2+LSE extensions, since FEX is working great on platforms like the Lenovo X13s as-is.

It's mainly a maintainability concern though, and currently the code paths for legacy hardware don't get in the way too much either so we're not rushing to drop support at the moment.
