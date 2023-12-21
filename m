From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run chown in fakeRootCommands in dockerTools.buildLayeredImage: invalid argument
Date: Thu, 21 Dec 2023 13:58:24 +0000
Message-ID: <275705.c1866304173@nixpkgs.nixlore.dev>
In-Reply-To: <275705@nixpkgs.nixlore.dev>
References: <275705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275705#issuecomment-1866304173
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure you were actually able to chown before hand or was chown simply ignored? It shouldn't be possible in the build sandbox regardless of what tools you preload.
