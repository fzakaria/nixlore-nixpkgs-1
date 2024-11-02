From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Sat, 02 Nov 2024 15:09:05 +0000
Message-ID: <345965.c2453018641@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-2453018641
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(The snippet above changes the default lua package set, if you are using the lua51Packages or luajit, you will have to do it for those as well, the nixpkgs doc also mention how to use "packageOverrides")
