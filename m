From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: switch to openexr_3
Date: Wed, 25 Dec 2024 11:50:45 +0000
Message-ID: <366939.c2561856365@nixpkgs.nixlore.dev>
In-Reply-To: <366939@nixpkgs.nixlore.dev>
References: <366939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366939#issuecomment-2561856365
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Note that moving some of the packages to openexr_3 will need to go through staging (e.g. gst_all_1.gst-plugins-bad)
> 
> And actually I guess this PR should go to staging too.

I don't think so.

Number of affected packages in this PR is following:
```
Package: added 0, removed 0, changed 97, Rebuild: linux 97, darwin 6
```
