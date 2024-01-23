From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run chown in fakeRootCommands in dockerTools.buildLayeredImage: invalid argument
Date: Tue, 23 Jan 2024 19:20:52 +0000
Message-ID: <275705.c1906771323@nixpkgs.nixlore.dev>
In-Reply-To: <275705@nixpkgs.nixlore.dev>
References: <275705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275705#issuecomment-1906771323
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are able to change filesystem owner/groups without having root, I would like to know how because that sounds like a kernel security vulnerability to me. If you do need to chown, you have to do this at container start.
