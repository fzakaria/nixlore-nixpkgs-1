From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmsd-tng: 1.12.1 -> 2.6.1
Date: Sun, 18 Aug 2024 15:57:22 +0000
Message-ID: <335405.c2295309551@nixpkgs.nixlore.dev>
In-Reply-To: <335405@nixpkgs.nixlore.dev>
References: <335405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335405#issuecomment-2295309551
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that there will always be a `cmake` error if there's a missing dependency so removed the unnecessary `cmake`.
