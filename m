From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minetest: Minetest has begun the process of changing to Luanti
Date: Tue, 22 Oct 2024 09:45:15 +0000
Message-ID: <350344.c2428805473@nixpkgs.nixlore.dev>
In-Reply-To: <350344@nixpkgs.nixlore.dev>
References: <350344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350344#issuecomment-2428805473
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The process is not that complex, we just rename and alias the package and module. 5.9 is still named "minetest", so we should wait for 5.10.

edit: the module is a bit more complex because we have to either migrate/detect old state or at least document how to migrate it
