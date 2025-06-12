From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: use django rather than django_5 in dependencies
Date: Thu, 12 Jun 2025 14:42:57 +0000
Message-ID: <415405.c2967129244@nixpkgs.nixlore.dev>
In-Reply-To: <415405@nixpkgs.nixlore.dev>
References: <415405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415405#issuecomment-2967129244
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is not required because of the overwrite in line 41, right?

Yes. That's why it's zero rebuilds.
