From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Thu, 13 Feb 2025 23:06:34 +0000
Message-ID: <381453.c2657893548@nixpkgs.nixlore.dev>
In-Reply-To: <381453@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#issuecomment-2657893548
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this require `meta.badPlatforms = lib.platforms.aarch64-darwin;` or `meta.platforms = lib.platforms.linux;`? I can't get the tests to pass on `aarch64-darwin`, but it seems to be due to pydicom's tests failing, so that's probably not necessary.
