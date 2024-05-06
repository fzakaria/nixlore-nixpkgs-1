From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: move storage.settings default into config
Date: Mon, 06 May 2024 14:11:56 +0000
Message-ID: <307498.c2096119225@nixpkgs.nixlore.dev>
In-Reply-To: <307498@nixpkgs.nixlore.dev>
References: <307498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307498#issuecomment-2096119225
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems a `lib.mkDefault` on all? options would've been a good idea.
