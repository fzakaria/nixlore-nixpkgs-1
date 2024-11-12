From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gdal: disable flaky tests; fix darwin
Date: Tue, 12 Nov 2024 00:06:21 +0000
Message-ID: <354783.c2469319277@nixpkgs.nixlore.dev>
In-Reply-To: <354783@nixpkgs.nixlore.dev>
References: <354783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354783#issuecomment-2469319277
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split off the version bump to a separate PR if we don't want to merge the bump. So we can just disable tests causing issues before release if maintainers don't feel comfortable bumping the package now.
