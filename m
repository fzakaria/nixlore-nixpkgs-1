From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.boto3-stubs: 1.34.160 -> 1.34.161, python312Packages.botocore-stubs: 1.34.160 -> 1.34.161
Date: Tue, 27 Aug 2024 12:57:42 +0000
Message-ID: <334781.c2312492629@nixpkgs.nixlore.dev>
In-Reply-To: <334781@nixpkgs.nixlore.dev>
References: <334781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334781#issuecomment-2312492629
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bucketstore uses moto 4.x and in nixpkgs moto is 5.x which breaks. I added a upstream PR to fix this. https://github.com/jpetrucciani/bucketstore/pull/34
