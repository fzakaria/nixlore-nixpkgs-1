From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdt-language-server fails to initialize Gradle workspace
Date: Wed, 20 Mar 2024 22:46:40 +0000
Message-ID: <297180.c2010804572@nixpkgs.nixlore.dev>
In-Reply-To: <297180@nixpkgs.nixlore.dev>
References: <297180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297180#issuecomment-2010804572
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the `README.md` it says that it "Supports compiling projects from Java 1.5 through 19", so the best thing to do for now, as you just did, is to pin the jdk version to `jdk17`.
I'll open a PR
