From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lib/licenses:_mark_`watcom`_as_non=E2=80=90Free?=
Date: Fri, 01 Nov 2024 14:51:17 +0000
Message-ID: <352608.r2410225858@nixpkgs.nixlore.dev>
In-Reply-To: <352608@nixpkgs.nixlore.dev>
References: <352608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352608#pullrequestreview-2410225858
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> 7zz could be a problem as it affects some kde games and composer 

fwiw composer seems to fall back on `unzip` if needed: https://github.com/composer/composer/blob/5a75d3241418c47128647c9d55e599dec492d406/README.md?plain=1#L56

Also, building `composer` is relatively cheap, so I wouldn't consider it that bad. Can't talk about the KDE stuff.

Feel free to perform the change here, otherwise I'd do it in a follow-up soonish.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
