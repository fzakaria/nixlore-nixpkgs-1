From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 12 Sep 2024 20:14:47 +0000
Message-ID: <331150.c2347156257@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2347156257
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if we want to do any cleanup for users updating from 0.4 to 0.6, as they will have both a desktop entry and an app config that will cause issues. I can't think of a good way to do such cleanup without potentially causing other issues...

Yeah, I guess this is an unfortunate side-effect of not having install/uninstall scripts. Maybe our best option would be to add a module for nexusmods-app that adds a few activation scripts.

Otherwise the best option is to just document that these manual migration steps are necessary as upstream haven't added anything to handle these version migrations on their own.
