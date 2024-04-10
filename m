From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: electron-unwrapped-28.2.10
Date: Wed, 10 Apr 2024 15:35:57 +0000
Message-ID: <302457.c2047877552@nixpkgs.nixlore.dev>
In-Reply-To: <302457@nixpkgs.nixlore.dev>
References: <302457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302457#issuecomment-2047877552
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would I integrate your workaround with my setup?

Well, you need to figure out which electron version is used by Obsidian and write another override for it. Or override it directly within Obsidian package. Or just switch to master, the workaround is not required there.
