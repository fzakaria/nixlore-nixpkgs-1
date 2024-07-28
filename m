From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] speechd: introduce minimal variant, use it everywhere, inject big variant impurely
Date: Sun, 28 Jul 2024 10:19:48 +0000
Message-ID: <329658.c2254463448@nixpkgs.nixlore.dev>
In-Reply-To: <329658@nixpkgs.nixlore.dev>
References: <329658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329658#issuecomment-2254463448
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I think of it, I'm not sure if `services.speechd` is the best place, maybe `programs.speechd`?

I don't care really.  But now when it's new (not even on master yet) such changes are easiest.  So I'm just posting this note...
