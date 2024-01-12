From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate doc comments
Date: Fri, 12 Jan 2024 13:26:56 +0000
Message-ID: <262987.c1889204109@nixpkgs.nixlore.dev>
In-Reply-To: <262987@nixpkgs.nixlore.dev>
References: <262987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262987#issuecomment-1889204109
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to migrate _all_ multiline comments to `/** */`, not just the ones meant for doc comments

@infinisil it is impossible to know automatically which comments should be "doc-comments". I thought we might use this as a starting point and merge subsequent manually reviewed changes (e.g. starting with the files in /lib folder)
once the nixos-render-docs tooling is fixed.
