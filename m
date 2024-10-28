From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdroidserver: Add libvirt
Date: Mon, 28 Oct 2024 19:50:13 +0000
Message-ID: <351951.c2442486897@nixpkgs.nixlore.dev>
In-Reply-To: <351951@nixpkgs.nixlore.dev>
References: <351951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351951#issuecomment-2442486897
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jugendhacker 
Yes, the buildserver VM must be prepared first with makebuildserver script from fdroidserver repo which has to be executed just occasionally to update the build server. This PR makes it possible to use NixOS fdroidserver package with the existing build server instead of having to use fdroidserver from git.
