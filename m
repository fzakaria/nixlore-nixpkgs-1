From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] limine: 9.0.1 -> 9.2.0, update licenses, enable BIOS, run NixOS tests, migrate to finalAttrs
Date: Mon, 17 Mar 2025 11:49:28 +0000
Message-ID: <389272.c2729195430@nixpkgs.nixlore.dev>
In-Reply-To: <389272@nixpkgs.nixlore.dev>
References: <389272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389272#issuecomment-2729195430
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did notice a bug in the `boot.loader.limine` module, in that the indentation of the python script doing the install seems to be indented too far for the `subprocess.Popen` to run, unless the `forceMbr` option is true. This seems like a bug, and as a result, I could only get Limine to install in a BIOS mode if I set `forceMbr`.

This is fixed in #389899
