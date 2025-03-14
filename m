From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: disallow setting config, options in specialArgs of evalModules
Date: Fri, 14 Mar 2025 14:28:48 +0000
Message-ID: <388834.r2685757859@nixpkgs.nixlore.dev>
In-Reply-To: <388834@nixpkgs.nixlore.dev>
References: <388834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388834#pullrequestreview-2685757859
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this a good idea in general.
I would even propose to also do the same for `options`. It might be not as common as config but may lead to the same kind of errors.

My only thing concern beeing the `assert`preloads eager evaluation of specialArgs to all submodule evaluations. Although it is comparably small; I would still be interested how performance is impacted by this. 

cc: @infinisil

> ... (actions log) ...
> ofborg-eval — ^.^!

Why is there no performance report in this pr ?
