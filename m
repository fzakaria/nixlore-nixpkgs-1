From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Sun, 24 Mar 2024 16:59:10 +0000
Message-ID: <291640.c2016870222@nixpkgs.nixlore.dev>
In-Reply-To: <291640@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#issuecomment-2016870222
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have #290684 which may fix dotnet the sandbox problems.  It looks like you're getting an executable with a broken signature. 

Edit: I tested this locally, and that PR does fix builds of self-contained executables (e.g. `zsh: killed     ./result/bin/jellyfin`) in a sandbox.
