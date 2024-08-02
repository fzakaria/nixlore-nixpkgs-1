From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: fix by adding distutils dependency
Date: Fri, 02 Aug 2024 21:25:03 +0000
Message-ID: <331853.c2266162452@nixpkgs.nixlore.dev>
In-Reply-To: <331853@nixpkgs.nixlore.dev>
References: <331853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331853#issuecomment-2266162452
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken on darwin because `jaraco-path` fails to build there.
