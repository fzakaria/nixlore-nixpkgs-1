From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Build_failure:_tandoor-recipes_due_to_CVE-2024-28397_in_pyt?= =?utf-8?q?hon3.11-js2py-0.74=E2=80=99?=
Date: Sat, 26 Oct 2024 14:51:10 +0000
Message-ID: <351433.c2439608292@nixpkgs.nixlore.dev>
In-Reply-To: <351433@nixpkgs.nixlore.dev>
References: <351433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351433#issuecomment-2439608292
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Notify maintainers
> 
> @SuperSandro2000 @dotlambda

Neither of us maintains js2py or tandoor-recipes.

Anyway, you can fix this by backporting https://github.com/NixOS/nixpkgs/pull/349550/files#diff-adffb0f8316acf865648fcf8b2954b99b524aeeac1edad7b811d6495a1fd1fc5 to `release-24.05`.
