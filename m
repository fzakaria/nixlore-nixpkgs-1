From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override cargo build command
Date: Fri, 02 Aug 2024 06:45:24 +0000
Message-ID: <331687.c2264678804@nixpkgs.nixlore.dev>
In-Reply-To: <331687@nixpkgs.nixlore.dev>
References: <331687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331687#issuecomment-2264678804
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildInputs never get added to the path, there's no hook for that, you have to wrap the program

or if you only want it on PATH during the build, use `nativeBuildInputs` instead
