From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oclgrind: use LLVM 12
Date: Tue, 21 Nov 2023 17:17:51 +0000
Message-ID: <268395.c1821339329@nixpkgs.nixlore.dev>
In-Reply-To: <268395@nixpkgs.nixlore.dev>
References: <268395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268395#issuecomment-1821339329
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inside the package definition file, at the arguments (top of file), change llvmPackages to llvmPackages_12
