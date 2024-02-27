From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xxhash: init at 0.2
Date: Tue, 27 Feb 2024 16:17:18 +0000
Message-ID: <291851.c1966926259@nixpkgs.nixlore.dev>
In-Reply-To: <291851@nixpkgs.nixlore.dev>
References: <291851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291851#issuecomment-1966926259
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I re-added ctypes to both the buildInputs and propagatedBuildInputs

This is not needed. But you have to take care of spelling “propagated” properly.
