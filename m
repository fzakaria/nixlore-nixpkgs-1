From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: 0.28.0 -> 0.28.1
Date: Fri, 10 Nov 2023 02:48:57 +0000
Message-ID: <266341.c1804993812@nixpkgs.nixlore.dev>
In-Reply-To: <266341@nixpkgs.nixlore.dev>
References: <266341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266341#issuecomment-1804993812
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the generous help :D

There was also an upstream commit for `kphotoalbum` that applies and fixes the build against `exiv2` 0.28.1.
With `photoqt`, I could only find https://github.com/luspi/photoqt/commit/23e03360adefebadbccfb4ac4f1628caeea216f7, but the repo is labelled as a mirror, and the patch does not apply to our version. So I kept using `substituteInPlace` for that.
