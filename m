From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hostname being set too late during bootup causes mismatching log metadata.
Date: Mon, 10 Jun 2024 23:29:31 +0000
Message-ID: <318907.c2159484142@nixpkgs.nixlore.dev>
In-Reply-To: <318907@nixpkgs.nixlore.dev>
References: <318907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318907#issuecomment-2159484142
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why this was chosen as an example and not just standard behavior, I don't know.

Me neither. I don't see a reason not to have that file. @dasJ may be more knowledgeable, but I'd say go for it.
Also systemd-based initrd is somewhat young, so I feel like the probability for spacebar heating is somewhat low.
