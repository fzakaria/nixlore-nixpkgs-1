From: "pdietl" <pdietl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "patchelf: wrong ELF type" messages from audit-tmpdir.sh setup hook when building
Date: Fri, 06 Sep 2024 00:48:30 +0000
Message-ID: <334969.c2332972406@nixpkgs.nixlore.dev>
In-Reply-To: <334969@nixpkgs.nixlore.dev>
References: <334969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334969#issuecomment-2332972406
X-GitHub-Login: pdietl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Here is a version with only one additional subprocess call and only when the file is already determined to be an ELF file: https://github.com/pdietl/nixpkgs/commit/5373e7d31041b6013c600ffce76362d64afbe144
