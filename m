From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj-data: add proj-data package and integration support
Date: Thu, 07 Mar 2024 16:02:09 +0000
Message-ID: <290643.c1983837459@nixpkgs.nixlore.dev>
In-Reply-To: <290643@nixpkgs.nixlore.dev>
References: <290643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290643#issuecomment-1983837459
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can [4c88316](https://github.com/NixOS/nixpkgs/commit/4c8831692498c4c739db9d316b766def2f5edab0) be reverted once this is merged?

No, I don't think so. You have to explicitly enable required proj-data grids using `proj.withProjData [ "<PROJ-DATA-GRID>" ]'` to use them and we don't have any grids enabled during pyproj tests.
