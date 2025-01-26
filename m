From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: doesn't provide mpiexec/mpirun on Nixpkgs-24.11
Date: Sun, 26 Jan 2025 12:22:31 +0000
Message-ID: <376951.c2614372822@nixpkgs.nixlore.dev>
In-Reply-To: <376951@nixpkgs.nixlore.dev>
References: <376951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376951#issuecomment-2614372822
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably needs 1e27420d4e762e0d43a8412b280e71afb1821263 and https://github.com/NixOS/nixpkgs/commit/eeffd96dbd1fa95190b1e48022ff46fd3faf94cd backported, if possible.
