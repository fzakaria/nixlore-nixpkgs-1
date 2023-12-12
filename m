From: "tumic0" <tumic0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 13.11 -> 13.12
Date: Tue, 12 Dec 2023 16:58:54 +0000
Message-ID: <273681.c1852439339@nixpkgs.nixlore.dev>
In-Reply-To: <273681@nixpkgs.nixlore.dev>
References: <273681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273681#issuecomment-1852439339
X-GitHub-Login: tumic0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> QtPBFImageplugin version 3 required.

Just a note what "required" means here. If you start GPXSee 13.12 with the old (2.x) plugin all will work fine until you reach the overzoom levels which will display visually broken maps. Nothing should however crash.
