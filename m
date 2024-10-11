From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Fri, 11 Oct 2024 10:14:48 +0000
Message-ID: <347724.c2407093574@nixpkgs.nixlore.dev>
In-Reply-To: <347724@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#issuecomment-2407093574
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as in, they build successfully at least.

yeps, but I worry about the runtime consequences.

I've asked the question on the spatialite mailing list (pending approval), and also to the freebsd maintainer (they have the same issue of course) to see what they think.

**Edit(jtojnar)**: It has been approved: https://groups.google.com/g/spatialite-users/c/FLBqJNIDkNQ
