From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Tue, 15 Apr 2025 07:18:03 +0000
Message-ID: <398653.c2804069167@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#issuecomment-2804069167
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.  I mannualy set  doCheck = !stdenv.hostPlatform.isDarwin; since a lot of tests fail on macos.
2.  I would prefer to add a setupHook in pocl to set env OCL_ICD_VENDORS. But i am not sure if it will cause some side effect.
