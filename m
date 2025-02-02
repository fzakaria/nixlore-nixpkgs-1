From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/userborn: fix setting hostPlatform
Date: Sun, 02 Feb 2025 21:34:00 +0000
Message-ID: <378940.c2629564279@nixpkgs.nixlore.dev>
In-Reply-To: <378940@nixpkgs.nixlore.dev>
References: <378940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378940#issuecomment-2629564279
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test userborn
@ofborg test userborn-mutable-users userborn-immutable-users
@ofborg test userborn-mutable-etc userborn-immutable-etc

@ofborg test user-enable-option mutableUsers
