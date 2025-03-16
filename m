From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: disallow setting config, options in specialArgs of evalModules
Date: Sun, 16 Mar 2025 12:56:35 +0000
Message-ID: <388834.c2727382558@nixpkgs.nixlore.dev>
In-Reply-To: <388834@nixpkgs.nixlore.dev>
References: <388834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388834#issuecomment-2727382558
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is some follow-up work possible to improve the handling of `_module.args` and `specialArgs` collisions. Otherwise this look nice. Thanks for also adding the same strictness for `options` :heart:
