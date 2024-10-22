From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Tue, 22 Oct 2024 15:37:09 +0000
Message-ID: <347724.c2429620440@nixpkgs.nixlore.dev>
In-Reply-To: <347724@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#issuecomment-2429620440
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From my point of view, yes, we should merge that as soon as possible yes. We might have some cleaning to do in the geospatial owned packages after (removing the `withHttp = true` thing in packages that don't really need it), but it can probably wait.

Yes, once this PR is merged we should start cleaning our package from `withHttp = true` workaround.
