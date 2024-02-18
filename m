From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverdm: init at 0.20
Date: Sun, 18 Feb 2024 20:20:22 +0000
Message-ID: <289757.c1951434860@nixpkgs.nixlore.dev>
In-Reply-To: <289757@nixpkgs.nixlore.dev>
References: <289757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289757#issuecomment-1951434860
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-n-n-a-l-e-e according to [darwin ofborg logs](https://logs.ofborg.org/?key=nixos/nixpkgs.289757&attempt_id=6d7f3ed0-d7a4-4289-a918-3dbff9bec787), is it needed to patch some source files?

sure. first one patches your github repo. 2nd one will patch the gitlab debian repo.

[github 0001-darwin-build-fixes.patch.gz](https://github.com/NixOS/nixpkgs/files/14324303/0001-darwin-build-fixes.patch.gz)
[debian 0001-darwin-build-fixes.patch.gz](https://github.com/NixOS/nixpkgs/files/14324307/0001-darwin-build-fixes.patch.gz)
