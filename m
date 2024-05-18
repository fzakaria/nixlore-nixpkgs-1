From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imhex run failure.
Date: Sat, 18 May 2024 10:07:02 +0000
Message-ID: <309532.c2118757418@nixpkgs.nixlore.dev>
In-Reply-To: <309532@nixpkgs.nixlore.dev>
References: <309532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309532#issuecomment-2118757418
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can repro on master, but can't repro if I checkout d242920707fa99e5f3de8369a49a475ede22c7d3 and build from it, it should be possible to bisect and find out at what point this broke.
