From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Wed, 06 Dec 2023 02:11:57 +0000
Message-ID: <270537.r1766502606@nixpkgs.nixlore.dev>
In-Reply-To: <270537@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#pullrequestreview-1766502606
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this callPackage will do the right thing with packages that depend on each other. I can imagine using this via an identity function or an import and then using a standard callPackage. 

That being said, this is a good addition into our standard library, often needed.
