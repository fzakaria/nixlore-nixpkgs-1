From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pjsip: fix build on python 3.12
Date: Wed, 10 Jul 2024 20:32:11 +0000
Message-ID: <325827.c2221391536@nixpkgs.nixlore.dev>
In-Reply-To: <325827@nixpkgs.nixlore.dev>
References: <325827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325827#issuecomment-2221391536
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be tempted to just make it unconditional.. fewer ways of going wrong. Should still work on 3.11 with those changes shouldn't it?
