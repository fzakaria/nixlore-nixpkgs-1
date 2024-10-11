From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Fri, 11 Oct 2024 07:38:52 +0000
Message-ID: <347724.rc1796551753@nixpkgs.nixlore.dev>
In-Reply-To: <347724.rc1796120498@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev> <347724.rc1796120498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#discussion_r1796551753
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialite/xmlNanoHTTPCleanup.patch b/pkgs/development/libraries/libspatialite/xmlNanoHTTPCleanup.patch

> Actually, all loading XML from web will be broken:
> 
> [Dushistov/libspatialite@156e902/src/gaiageo/gg_xml.c#L2891](https://github.com/Dushistov/libspatialite/blob/156e902140c96dbcdc87409ac5824b1e6575ad84/src/gaiageo/gg_xml.c#L2891)

This seems pretty impactful. I don't see how we can merge that without an upstream patch.
