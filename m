From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdt-language-server fails to initialize Gradle workspace
Date: Thu, 21 Mar 2024 09:25:36 +0000
Message-ID: <297180.c2011728742@nixpkgs.nixlore.dev>
In-Reply-To: <297180@nixpkgs.nixlore.dev>
References: <297180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297180#issuecomment-2011728742
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ony I think you are not actually using the current jdt.ls package. I see that because you are executing `jdt-language-server` and this changed in PR #279285. So actually, the PR from @TomaSajt cannot address your issue unless you upgrade.

I think you can use your workaround with the override to `jdk17` for now, and eventually, after the PR is merged, update to the new version.
