From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Update apacheHttpdPackages
Date: Fri, 22 Mar 2024 11:43:52 +0000
Message-ID: <297846.c2014908435@nixpkgs.nixlore.dev>
In-Reply-To: <297846@nixpkgs.nixlore.dev>
References: <297846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297846#issuecomment-2014908435
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately looks like Redwax Apache Modules are no more released on https://redwax.eu/dist/rs/ neither on [Bitbucket server](https://source.redwax.eu/projects/RS/repos/mod_ca/browse) (no Git tags)

For example:

* mod_ca latest version for https://redwax.eu/dist/rs/ is 0.2.3
* mod_ca latest version for Git tags on [Bitbucket](https://source.redwax.eu/projects/RS/repos/mod_ca/browse) is 0.2.3
* but mod_ca latest version on [Bitbucket](https://source.redwax.eu/projects/RS/repos/mod_ca/commits/ffce887704991060645e8233f26927e0a998bbd4) according to Git history is 0.2.4

So we have to consider these as un-released until a Git tag is pushed for these versions.
It's too difficult to maintain versioning without Git tags.
