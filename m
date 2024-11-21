From: "barsoosayque" <barsoosayque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teal-language-server: dev-1 -> 0.0.5.1
Date: Thu, 21 Nov 2024 13:07:05 +0000
Message-ID: <356677.c2491099848@nixpkgs.nixlore.dev>
In-Reply-To: <356677@nixpkgs.nixlore.dev>
References: <356677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356677#issuecomment-2491099848
X-GitHub-Login: barsoosayque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @barsoosayque thanks for the bump. I am curious how you use teal and why ? notably luarocks has been rewritten in teal recently, would you be interested in trying to bump the luarocks package (later in another PR)?

Teal is a great tool for game scripting, as well as just plain lua, but I enjoy the features of teal. So I'm only interested in `teal-language-server` because it provides language server for our game scripts, I'm not actually running/building tl packages.

As for the changes, I'll try to make fixes on Saturday. I can also probably take a look at bumping `luarocks`, though the script for updating was broken for me the last time I checked, so it's a pain to update :pensive:
