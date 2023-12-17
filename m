From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: 0.8.5 -> 0.10.0
Date: Sun, 17 Dec 2023 19:10:12 +0000
Message-ID: <274806.c1859254164@nixpkgs.nixlore.dev>
In-Reply-To: <274806@nixpkgs.nixlore.dev>
References: <274806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274806#issuecomment-1859254164
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Frankly I have a bit of whiplash. Either constants like this ought to be extracted or they shouldn’t. One rule shouldn’t apply to name and another to version.

`version` will be changed during next version update, and it will always be changed everywhere that's why it makes sense for it to be a variable.

`pname`  and other references are coincidental. eg if repo gets forked, all build instructions will need to be pointing again.

as per previous comment, `There's no strict need to remove rec`, original version of master doesn't have those issues
