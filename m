From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.gi-gtk_4: Build fixes
Date: Sat, 10 Feb 2024 10:16:53 +0000
Message-ID: <287483.c1936963113@nixpkgs.nixlore.dev>
In-Reply-To: <287483@nixpkgs.nixlore.dev>
References: <287483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287483#issuecomment-1936963113
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

The gi-gtk_4 alias is unconventional but I think it makes sense.

I am confused about the pkgconfig workaround. Didn’t we enable that workaround by default? Are the overrides actually needed? \cc @sternenseemann
