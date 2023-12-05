From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clamav: add scanner option
Date: Tue, 05 Dec 2023 23:43:42 +0000
Message-ID: <271965.c1841807142@nixpkgs.nixlore.dev>
In-Reply-To: <271965@nixpkgs.nixlore.dev>
References: <271965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271965#issuecomment-1841807142
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how the other services were using `RuntimeDirectory` if at all, but it seems that https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectoryPreserve= might have been an alternative
