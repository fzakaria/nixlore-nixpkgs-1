From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Thu, 06 Feb 2025 07:30:17 +0000
Message-ID: <375449.c2639037041@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#issuecomment-2639037041
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, this PR is breaking spatialite_tools

This is unfortunate indeed. I did not assume those three failures on Linux to be regressions, my bad.
@tobim, do you think you can fix those downstream packages? Otherwise sure, we should revert this PR.
