From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Thu, 10 Oct 2024 21:04:09 +0000
Message-ID: <347724.rc1796091214@nixpkgs.nixlore.dev>
In-Reply-To: <347724.patch.1f09ed79a4fe@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev> <347724.patch.1f09ed79a4fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#discussion_r1796091214
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialite/xmlNanoHTTPCleanup.patch b/pkgs/development/libraries/libspatialite/xmlNanoHTTPCleanup.patch

You will probably also want to make conditional the header include.
