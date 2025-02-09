From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: fix build with noBrokenSymlinks
Date: Sun, 09 Feb 2025 17:21:44 +0000
Message-ID: <380309.c2646424463@nixpkgs.nixlore.dev>
In-Reply-To: <380309@nixpkgs.nixlore.dev>
References: <380309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380309#issuecomment-2646424463
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you give a few words of explanation why this is the right change to make?

It fixes the build failure caused by #370750. See https://github.com/NixOS/nixpkgs/issues/380279 for a similar issue. 

I tested the package and it works. Either `${fhs-env}/usr` never existed or it was removed in some update or refactor.
