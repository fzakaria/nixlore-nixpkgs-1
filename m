From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Sun, 06 Jul 2025 18:47:52 +0000
Message-ID: <405548.c3042335603@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#issuecomment-3042335603
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it really is time for [`lib.licenses.illegal`](https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2855478207) to be a thing then 😅

Oh, we’ve been there for a long time…

`lib.licenses.unfree` is how we tend to handle this kind of thing. I personally don’t love adding new packages with messed up copyright status but there is a lot of questionable stuff already in the tree.

> Looks like they started using `CLAassistant` since [Amulet-Team/Amulet-Map-Editor#530](https://github.com/Amulet-Team/Amulet-Map-Editor/pull/530) though (May 2022), so there exist some changes prior that are not "MIT-able", most notably [ALTB0ne](https://github.com/Amulet-Team/Amulet-Map-Editor/commits?author=ALTB0ne)'s (translations) and [naor2013](https://github.com/Amulet-Team/Amulet-Map-Editor/commits?author=naor2013)'s (a couple minor features) ...

These are clearly substantial enough contributions to be copyrightable. If they don’t have permission from these contributors then we can’t record this as Polyform regardless of what the repository says.
