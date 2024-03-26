From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to access writeShellApplication from flake
Date: Tue, 26 Mar 2024 22:45:50 +0000
Message-ID: <299318.c2021594857@nixpkgs.nixlore.dev>
In-Reply-To: <299318@nixpkgs.nixlore.dev>
References: <299318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299318#issuecomment-2021594857
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok yeah those replication steps are kinda nonsense (i forgot `.legacyPackages.x86_64-linux` because i'm new to flakes), but this does seem to be a bug that was fixed some time between c6a049a3d32293b24c0f894a840872cf67fd7c11 and c726225724e681b3626acc941c6f95d2b0602087
