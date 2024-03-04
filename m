From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] added drivers for the Brother MFC-9130CW
Date: Mon, 04 Mar 2024 20:49:25 +0000
Message-ID: <293304.c1977429343@nixpkgs.nixlore.dev>
In-Reply-To: <293304@nixpkgs.nixlore.dev>
References: <293304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293304#issuecomment-1977429343
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your first commit should create a maintainer object in `maintainers/maintainer-list.nix`. Then your packages can reference your maintainer object. Currently the CI fails because it does not exist.

Also make sure you commits follow the CONTRIBUTING guide mentioned in the PR template.
