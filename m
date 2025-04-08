From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation doesn't evaluate with custom module adding `config` & `options` to a submodule
Date: Tue, 08 Apr 2025 08:35:06 +0000
Message-ID: <396849.c2785667655@nixpkgs.nixlore.dev>
In-Reply-To: <396849@nixpkgs.nixlore.dev>
References: <396849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396849#issuecomment-2785667655
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This adds it to the side of the split where you need it.
> I assume the conflict is handled correctly - at least it builds.

My band-aid fix was a little uglier: I declared an empty `locations.<name>.alias` option. The types were merged correctly with the declarations from `location-options.nix` and the `config` part was "checked" correctly.

> #396907 disables _module.check during docs generation in submodules.

That was quick. I'll try to look into it today. Thanks!
