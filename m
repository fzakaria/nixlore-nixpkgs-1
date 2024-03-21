From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] little_boxes: init at 1.10.0
Date: Thu, 21 Mar 2024 02:00:43 +0000
Message-ID: <296973.c2011047341@nixpkgs.nixlore.dev>
In-Reply-To: <296973@nixpkgs.nixlore.dev>
References: <296973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296973#issuecomment-2011047341
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it normal for the `passthru.tests on aarch64-darwin` to take this long? It's been over a day since the job was queued.

Yes, it is. I don't know precisely why, but the bootstrap of Nixpkgs on the ARM Darwin machines is very slow.
