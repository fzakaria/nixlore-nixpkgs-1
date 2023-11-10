From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Fri, 10 Nov 2023 21:36:04 +0000
Message-ID: <266355.c1806464419@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1806464419
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry about merging so eagerly, figured it was good. Do you want a revert or what are next steps?

I don't think this is a regression for WSJTX generally; currently using it in the same configuration as @dotemup with flrig split mode and it works with my rig.

This PR came about while working on other issues around hamlib which I am working through.

Just my 2c, if others agree that this should be reverted then I'm happy to shelve and come back to it later.
