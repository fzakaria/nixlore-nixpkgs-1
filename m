From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtspeech: unable to located text-to-speech plugins
Date: Wed, 06 Mar 2024 19:54:10 +0000
Message-ID: <293701.c1981675839@nixpkgs.nixlore.dev>
In-Reply-To: <293701@nixpkgs.nixlore.dev>
References: <293701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293701#issuecomment-1981675839
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to integrate wrapQtAppsHook into the workflow.

Two things. Add `qt6.wrapQtAppsHook` to the `nix-shell` invocation, e.g. `nix-shell -p qt6.qtbase qt6.qtspeech qt6.wrapQtAppsHook`. And after building your application, run `wrapQtApp basic_example` before running it.
