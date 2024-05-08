From: "ifd3f" <ifd3f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caligula: init at 0.4.5
Date: Wed, 08 May 2024 07:00:38 +0000
Message-ID: <310023.c2099879474@nixpkgs.nixlore.dev>
In-Reply-To: <310023@nixpkgs.nixlore.dev>
References: <310023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310023#issuecomment-2099879474
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sodiboo yes, I can add myself as a maintainer in separate PR.

I've tested and it builds and runs on x86_64-darwin and aarch64-darwin, although it has that bug that prevents it from being used on disks in MacOS Sonoma. Wonder if it's possible to mark those versions as broken for now?
