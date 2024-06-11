From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: fix unpackPhase error
Date: Tue, 11 Jun 2024 09:29:16 +0000
Message-ID: <317780.c2160242459@nixpkgs.nixlore.dev>
In-Reply-To: <317780@nixpkgs.nixlore.dev>
References: <317780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317780#issuecomment-2160242459
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

consider using `fetchzip` instead. This will require you to update the hash
