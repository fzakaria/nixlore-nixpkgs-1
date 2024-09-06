From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.itk: init at 5.4.0
Date: Fri, 06 Sep 2024 21:12:43 +0000
Message-ID: <337775.c2334817936@nixpkgs.nixlore.dev>
In-Reply-To: <337775@nixpkgs.nixlore.dev>
References: <337775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337775#issuecomment-2334817936
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review happy on x86_64-linux (pydicom-seg already broken on master):

```
1 package marked as broken and skipped:

ezminc

4 packages failed to build:

python311Packages.pydicom-seg python311Packages.pydicom-seg.dist python312Packages.pydicom-seg python312Packages.pydicom-seg.dist

34 packages built:

ants c3d elastix intensity-normalization intensity-normalization.dist itk itk_5_2 mirtk mrtrix python311Packages.intensity-normalization python311Packages.intensity-normalization.dist python311Packages.itk python311Packages.medpy python311Packages.medpy.dist python311Packages.pymedio python311Packages.pymedio.dist python311Packages.pyradiomics python311Packages.pyradiomics.dist python311Packages.simpleitk python311Packages.simpleitk.dist python311Packages.torchio python311Packages.torchio.dist python312Packages.itk python312Packages.medpy python312Packages.medpy.dist python312Packages.pymedio python312Packages.pymedio.dist python312Packages.pyradiomics python312Packages.pyradiomics.dist python312Packages.simpleitk python312Packages.simpleitk.dist python312Packages.torchio python312Packages.torchio.dist simpleitk
```
