From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: delete opentracing
Date: Sat, 04 Nov 2023 15:06:46 +0000
Message-ID: <265032.c1793470434@nixpkgs.nixlore.dev>
In-Reply-To: <265032@nixpkgs.nixlore.dev>
References: <265032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265032#issuecomment-1793470434
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM as long as `python3Packages.ariadne` still builds successfully

Unfortunately no. I will draft this.

Maybe it can be fixed:

https://github.com/mirumee/ariadne/issues/649
