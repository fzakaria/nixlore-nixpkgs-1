From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 1.7.7 -> 1.8.0
Date: Fri, 31 May 2024 20:38:26 +0000
Message-ID: <315808.c2142947215@nixpkgs.nixlore.dev>
In-Reply-To: <315808@nixpkgs.nixlore.dev>
References: <315808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315808#issuecomment-2142947215
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There already was this PR (https://github.com/NixOS/nixpkgs/pull/315678), but I'm not 100% sure it won't just end up with `nomad_1_7` and `nomad_1_8` both referring to 1.8.0 after the merge.

So I made a PR here straight from the master branch that corrects versioning: https://github.com/NixOS/nixpkgs/pull/316247
