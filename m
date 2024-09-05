From: "pdietl" <pdietl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "patchelf: wrong ELF type" messages from audit-tmpdir.sh setup hook when building
Date: Thu, 05 Sep 2024 20:08:56 +0000
Message-ID: <334969.c2332544854@nixpkgs.nixlore.dev>
In-Reply-To: <334969@nixpkgs.nixlore.dev>
References: <334969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334969#issuecomment-2332544854
X-GitHub-Login: pdietl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Would it make more sense for this change to be made to `patchelf` itself to perhaps add a `--quiet` option, or to do it here?

You can see my shell implementation here https://github.com/pdietl/nixpkgs/tree/remove-patchelf-wrong-elf-type
