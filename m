From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: Add test for object store
Date: Sat, 09 Mar 2024 16:26:26 +0000
Message-ID: <288323.c1986905038@nixpkgs.nixlore.dev>
In-Reply-To: <288323@nixpkgs.nixlore.dev>
References: <288323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288323#issuecomment-1986905038
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is the bucket created in the first place? Can't seem to find that.

i guess when `nextcloud.config.objectstore.s3.autocreate = true;` the bucket should get automatically created with the first file upload using ` copySharedFile`

at least this seems to work in the nixos-shell vm
