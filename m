From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: citrix-workspace
Date: Fri, 01 Mar 2024 07:34:19 +0000
Message-ID: <292403.c1972670967@nixpkgs.nixlore.dev>
In-Reply-To: <292403@nixpkgs.nixlore.dev>
References: <292403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292403#issuecomment-1972670967
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observed the same issue yesterday and reached the same conclusion as @eclairevoyant. Unfortunately, there is no newer version of Citrix Workspace available, leaving us with the November 2023 release that requires OpenCV 4.7. I attempted to use `patchelf` to enable compatibility with OpenCV 4.9, but alas without success. For now, it seems I will have to mark these packages as broken.
