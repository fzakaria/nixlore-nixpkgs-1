From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcode{Intel,Amd}: create aliases after rename
Date: Sun, 08 Sep 2024 07:16:17 +0000
Message-ID: <340400.c2336576838@nixpkgs.nixlore.dev>
In-Reply-To: <340400@nixpkgs.nixlore.dev>
References: <340400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340400#issuecomment-2336576838
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work if you have `nixpkgs.config.allowAliases = false;`
https://github.com/NixOS/nixpkgs/pull/340450
