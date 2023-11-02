From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erofs-utils: 1.7 -> 1.7.1
Date: Thu, 02 Nov 2023 20:02:31 +0000
Message-ID: <265080.c1791462542@nixpkgs.nixlore.dev>
In-Reply-To: <265080@nixpkgs.nixlore.dev>
References: <265080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265080#issuecomment-1791462542
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test non-default-filesystems.erofs

This uses `useNixStoreImage` which builds an erofs filesystem image.
@ofborg test hibernate
