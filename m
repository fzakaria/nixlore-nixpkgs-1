From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linux-builder: set NIX_PATH nixpkgs to pkgs.path
Date: Sun, 19 Nov 2023 19:44:28 +0000
Message-ID: <268523.c1817958242@nixpkgs.nixlore.dev>
In-Reply-To: <268523@nixpkgs.nixlore.dev>
References: <268523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268523#issuecomment-1817958242
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's keep the builder fast and light, and solve the VM management problem separately, so that we can do a better job.
