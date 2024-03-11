From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudcompare: creation of .desktop entry
Date: Mon, 11 Mar 2024 10:13:35 +0000
Message-ID: <293291.c1988052308@nixpkgs.nixlore.dev>
In-Reply-To: <293291@nixpkgs.nixlore.dev>
References: <293291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293291#issuecomment-1988052308
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it's not building anymore.

Seems that [default jdk version](https://github.com/NixOS/nixpkgs/pull/273811) has been changed 2 days ago and gdal dependency do not build anymore.
I will look at it later, either by using gdalMinimal if it is possible, or fixing gdal.
