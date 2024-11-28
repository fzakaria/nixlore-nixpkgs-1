From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Thu, 28 Nov 2024 17:41:37 +0000
Message-ID: <354855.c2506578964@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2506578964
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked into the `python312Packages.dicom2nifti` issue yet, but this PR still has the problem that caused #277465 not to be merged, i.e., the Darwin build timing out in a pretty ridiculous way, apparently only finishing ~30% of the build. I don't have any Darwin machines to investigate but I really don't think 9.3.x should be taking 3x longer to build than 9.2.6.

@emilazy curious if you have any thoughts on this given you changed some Darwin-related compiler warnings settings for this package recently?
