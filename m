From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webmacs: use GCC instead of clang
Date: Fri, 10 Nov 2023 18:02:35 +0000
Message-ID: <266668.c1806182697@nixpkgs.nixlore.dev>
In-Reply-To: <266668@nixpkgs.nixlore.dev>
References: <266668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266668#issuecomment-1806182697
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to allow overriding the stdenv in `pythonBuildPackage` is on master, right? That’s weird there are no rebuilds on Darwin.
