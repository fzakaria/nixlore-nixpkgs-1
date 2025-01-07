From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing rclone remount due to non existing flag --remount
Date: Tue, 07 Jan 2025 10:21:51 +0000
Message-ID: <371735.c2574918349@nixpkgs.nixlore.dev>
In-Reply-To: <371735@nixpkgs.nixlore.dev>
References: <371735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371735#issuecomment-2574918349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can give a `noremount` option? Other than that I have no idea how to fix that on NixOS side without ugly hacks.
