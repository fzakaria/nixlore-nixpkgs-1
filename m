From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run chown in fakeRootCommands in dockerTools.buildLayeredImage: invalid argument
Date: Tue, 26 Dec 2023 16:38:22 +0000
Message-ID: <275705.c1869653817@nixpkgs.nixlore.dev>
In-Reply-To: <275705@nixpkgs.nixlore.dev>
References: <275705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275705#issuecomment-1869653817
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. We dropped fakechroot when proot already is enabled as it was causing issues. The chown program was still the same.
