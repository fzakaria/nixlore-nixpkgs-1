From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run chown in fakeRootCommands in dockerTools.buildLayeredImage: invalid argument
Date: Thu, 21 Dec 2023 05:38:29 +0000
Message-ID: <275705.c1865509799@nixpkgs.nixlore.dev>
In-Reply-To: <275705@nixpkgs.nixlore.dev>
References: <275705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275705#issuecomment-1865509799
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this a bit. I can change the permissions on the `/src` directory as long as I don't reference the unknown user `1001`.
