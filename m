From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: give advice on how to retain source tarball
Date: Tue, 22 Oct 2024 17:51:36 +0000
Message-ID: <350475.c2429900044@nixpkgs.nixlore.dev>
In-Reply-To: <350475@nixpkgs.nixlore.dev>
References: <350475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350475#issuecomment-2429900044
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could just do `system.extraDependencies [ factorio.src ];`
