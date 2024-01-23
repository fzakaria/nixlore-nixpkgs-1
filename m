From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run chown in fakeRootCommands in dockerTools.buildLayeredImage: invalid argument
Date: Tue, 23 Jan 2024 19:50:39 +0000
Message-ID: <275705.c1906815335@nixpkgs.nixlore.dev>
In-Reply-To: <275705@nixpkgs.nixlore.dev>
References: <275705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275705#issuecomment-1906815335
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does indeed seem to fix it! I'll open an MR now
