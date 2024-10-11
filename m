From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Fri, 11 Oct 2024 08:59:45 +0000
Message-ID: <347724.c2406957729@nixpkgs.nixlore.dev>
In-Reply-To: <347724@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#issuecomment-2406957729
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW with this patch, it also becomes possible to remove the override to `libxml2` in `gdal`
