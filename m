From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Tue, 13 Aug 2024 11:27:57 +0000
Message-ID: <334286.c2286014257@nixpkgs.nixlore.dev>
In-Reply-To: <334286@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#issuecomment-2286014257
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or migrate to Ceph 19.1.x (19.2.0 would be the final release), as [Ubuntu and Fedora](https://repology.org/project/ceph/versions) have done it.
