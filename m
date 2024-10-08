From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lzma data corruption issues behind proxy
Date: Tue, 08 Oct 2024 19:08:19 +0000
Message-ID: <322341.c2400617239@nixpkgs.nixlore.dev>
In-Reply-To: <322341@nixpkgs.nixlore.dev>
References: <322341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322341#issuecomment-2400617239
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try running something that fails with `nix-build -vvv` to see a specific download that fails, then maybe try curl on that exact URL a few times to see if it ever has any problems?
