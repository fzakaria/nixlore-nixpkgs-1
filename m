From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.gitdb: 4.0.10 -> 4.0.11
Date: Tue, 21 Nov 2023 16:23:56 +0000
Message-ID: <268913.c1821248433@nixpkgs.nixlore.dev>
In-Reply-To: <268913@nixpkgs.nixlore.dev>
References: <268913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268913#issuecomment-1821248433
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked a bit more into issue in `skytemple-files`, and it seems to be caused by Pillow 10.1.0 update. Created an issue in upstream repo (https://github.com/SkyTemple/skytemple-files/issues/449) because I have no idea what's going on here.
