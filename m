From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-notify_push.tests: fix the eval
Date: Sat, 06 Jul 2024 21:26:57 +0000
Message-ID: <325111.c2211973774@nixpkgs.nixlore.dev>
In-Reply-To: <325111@nixpkgs.nixlore.dev>
References: <325111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325111#issuecomment-2211973774
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch :facepalm: 

Perhaps it would make sense to generate the tests using `filterAttrs` instead?
