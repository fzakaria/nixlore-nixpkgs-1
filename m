From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipu6: update packages
Date: Fri, 11 Oct 2024 16:50:57 +0000
Message-ID: <347918.c2407787608@nixpkgs.nixlore.dev>
In-Reply-To: <347918@nixpkgs.nixlore.dev>
References: <347918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347918#issuecomment-2407787608
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `linuxPackages.ipu6-drivers` fails to build.

We should probably update the `broken` attribute so it won't try (and fail to build) on 6.6.
