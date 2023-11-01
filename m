From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste-classic: init at unstable-2020-12-08
Date: Wed, 01 Nov 2023 15:52:44 +0000
Message-ID: <264717.c1789204154@nixpkgs.nixlore.dev>
In-Reply-To: <264717@nixpkgs.nixlore.dev>
References: <264717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264717#issuecomment-1789204154
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchzip` did not like the ?v= query string. Added `extension = "zip";`, building again.
