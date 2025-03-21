From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Fri, 21 Mar 2025 15:42:49 +0000
Message-ID: <332358.c2743761349@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#issuecomment-2743761349
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a long time and invaluable input and help from @dwt, this PR is now ready for review!

Friendly ping to the maintainers @jpotier, @nathyong, @ddelabru,
as well as previous participants @matteo-pacini, @DontEatOreo.

For some reason modules updates that are downloaded are never actually stored and upon next launch of Rack the same list of updatable modules is shown.
I assume this has to do with the user folder…
