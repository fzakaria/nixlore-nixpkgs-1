From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Fri, 08 Mar 2024 08:34:31 +0000
Message-ID: <294194.c1985266843@nixpkgs.nixlore.dev>
In-Reply-To: <294194@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#issuecomment-1985266843
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the right place and time to include this, but something that's caused a lot of confusion for me was that `makeScope` doesn't do any of the splicing shenanigans. So when doing cross-compilation, you'll get incorrect variants of packages in `nativeBuildInputs`.

Is it worth leaving a note and pointing people at the undocumented `makeScopeWithSplicing'` just for awareness? Or wait until that's documented?
