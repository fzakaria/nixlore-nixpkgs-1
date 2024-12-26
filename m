From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: switch to openexr_3
Date: Thu, 26 Dec 2024 15:46:40 +0000
Message-ID: <366939.c2562900439@nixpkgs.nixlore.dev>
In-Reply-To: <366939@nixpkgs.nixlore.dev>
References: <366939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366939#issuecomment-2562900439
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Note that moving some of the packages to openexr_3 will need to go through staging (e.g. gst_all_1.gst-plugins-bad)
> > 
> > 
> > And actually I guess this PR should go to staging too.
> 
> I don't think so.
> 
> Number of affected packages in this PR is following:
> 
> ```
> Package: added 0, removed 0, changed 97, Rebuild: linux 97, darwin 6
> ```

The labels are off then? When I tried nixpkgs-review, I had a higher amounts of rebuids... I'll test again a bit later
