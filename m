From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expand-response-params: Fix windows build
Date: Thu, 12 Sep 2024 17:46:17 +0000
Message-ID: <341299.c2346892093@nixpkgs.nixlore.dev>
In-Reply-To: <341299@nixpkgs.nixlore.dev>
References: <341299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341299#issuecomment-2346892093
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I see the only nixpkgs usage of expand-response-params is cc-wrapper which is now fixed so removed the `no guarantees` part of the commit msg.
