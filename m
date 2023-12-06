From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-encryption-sdk-cli: fix build, pin urllib3
Date: Wed, 06 Dec 2023 16:17:23 +0000
Message-ID: <272215.c1843225159@nixpkgs.nixlore.dev>
In-Reply-To: <272215@nixpkgs.nixlore.dev>
References: <272215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272215#issuecomment-1843225159
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks for the fix!
I have added the `backport: release-23.11` to also fix the build on 23.11 release.
