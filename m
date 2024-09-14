From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pcsc-safenet: 10.8.28 -> 10.8.1050
Date: Sat, 14 Sep 2024 11:34:54 +0000
Message-ID: <341808.c2350960414@nixpkgs.nixlore.dev>
In-Reply-To: <341808@nixpkgs.nixlore.dev>
References: <341808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341808#issuecomment-2350960414
X-GitHub-Login: tmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, should probably still use digicert, because globasign seem to just overwrite the same file when updating, and we don't want that.
