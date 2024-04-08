From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Mon, 08 Apr 2024 10:33:49 +0000
Message-ID: <302442.c2042405909@nixpkgs.nixlore.dev>
In-Reply-To: <302442@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#issuecomment-2042405909
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `neorg` has a `nvim-nio ~> 1.7` constraint, which means it won't work with version 1.9 and beyond.
