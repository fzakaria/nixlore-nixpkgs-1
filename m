From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flowtime: remove unused dependencies
Date: Thu, 07 Dec 2023 14:08:39 +0000
Message-ID: <272124.c1845407025@nixpkgs.nixlore.dev>
In-Reply-To: <272124@nixpkgs.nixlore.dev>
References: <272124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272124#issuecomment-1845407025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lets add a short comment to that
```
# error: incompatible pointer to integer conversion
broken = stdenv.isDarwin;
```
