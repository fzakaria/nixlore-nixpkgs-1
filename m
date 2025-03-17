From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-cli: No native build was found for platform=linux arch=x64 runtime=node abi=115 uv=1 libc=glibc node=20.18.3
Date: Mon, 17 Mar 2025 22:28:01 +0000
Message-ID: <390777.c2731083631@nixpkgs.nixlore.dev>
In-Reply-To: <390777@nixpkgs.nixlore.dev>
References: <390777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390777#issuecomment-2731083631
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisected to 0cebbcb02b3d48424a07395595e59f71d74ddc45 (https://github.com/NixOS/nixpkgs/pull/378937)
Maybe the issue is `--ignore-scripts`?
cc @Tobix99 @wolfgangwalther @eclairevoyant
