From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.5.6 -> 2.6.2
Date: Mon, 08 Jan 2024 14:54:25 +0000
Message-ID: <273948.c1881164922@nixpkgs.nixlore.dev>
In-Reply-To: <273948@nixpkgs.nixlore.dev>
References: <273948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273948#issuecomment-1881164922
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Options to fix QGIS-LTR:

1. keep local version of PDAL 2.5.6 and build QGIS-LTR with that until https://github.com/qgis/QGIS/pull/54940 is backported
2. manually create working patch from https://github.com/qgis/QGIS/pull/54940 and apply it to QGIS-LTR
3. disable PDAL for QGIS-LTR

Which option would you choose ?
