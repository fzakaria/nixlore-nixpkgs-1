From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bite: init at 0.2.1
Date: Fri, 19 Apr 2024 09:38:02 +0000
Message-ID: <304829.c2066204019@nixpkgs.nixlore.dev>
In-Reply-To: <304829@nixpkgs.nixlore.dev>
References: <304829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304829#issuecomment-2066204019
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pixmaps only appears in all of nixpkgs ~300 times. how do I know when I need to add files here / when would I not need to?

You can also use `$out/share/icons/hicolor/64x64/apps`. See https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html

> should basically all gui apps have a desktop file?

Mostly yes.
