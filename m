From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: fix static build (fixes nixStatic)
Date: Sat, 17 Aug 2024 21:12:53 +0000
Message-ID: <335458.c2294987129@nixpkgs.nixlore.dev>
In-Reply-To: <335458@nixpkgs.nixlore.dev>
References: <335458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335458#issuecomment-2294987129
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably correct for now, but as mentioned in the other issue we should probably separate the python scripts so that other platforms that can't build python (openbsd was mentioned I think) can build this
