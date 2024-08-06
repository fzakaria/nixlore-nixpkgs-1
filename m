From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Tue, 06 Aug 2024 16:16:28 +0000
Message-ID: <332719.c2271664704@nixpkgs.nixlore.dev>
In-Reply-To: <332719@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#issuecomment-2271664704
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build userborn

@ofborg test userborn
@ofborg test userborn-mutable-users userborn-immutable-users
@ofborg test userborn-mutable-etc userborn-immutable-etc
