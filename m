From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monado: Add missing optional dependencies
Date: Fri, 01 Mar 2024 20:46:41 +0000
Message-ID: <292639.c1973894020@nixpkgs.nixlore.dev>
In-Reply-To: <292639@nixpkgs.nixlore.dev>
References: <292639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292639#issuecomment-1973894020
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm keeping this as a draft for now until I have tested this. For some reason, the compiler is failing when trying to build the 6.6.19 kernel. I've tested the build manually using `cmake` and the git repository, and it works there, so I don't see any reason this should fail.
