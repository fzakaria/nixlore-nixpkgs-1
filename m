From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.Rhisat2: fix build
Date: Mon, 22 Apr 2024 20:08:24 +0000
Message-ID: <302192.c2070864666@nixpkgs.nixlore.dev>
In-Reply-To: <302192@nixpkgs.nixlore.dev>
References: <302192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302192#issuecomment-2070864666
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird, it's not the same error message as ofborg's. It clearly says `* DONE (XML)`. Are you sure it's related?

rPackages.XML alone does not build on my M2 machine for the code base at this PR stage. Maybe ofborg does not rebuild XML package (maybe updated?)
