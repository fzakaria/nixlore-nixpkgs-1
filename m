From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: shutdown build server in postPhases
Date: Tue, 08 Apr 2025 17:10:16 +0000
Message-ID: <397133.c2787132881@nixpkgs.nixlore.dev>
In-Reply-To: <397133@nixpkgs.nixlore.dev>
References: <397133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397133#issuecomment-2787132881
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of shutting the build servers down after the build, couldn't we just simply prevent them from starting up in the first place by passing --disable-build-servers to dotnet build or setting DOTNET_CLI_USE_MSBUILD_SERVER=false?

Yeah, I'm not against that, I just figured it's on by default for a reason.  I have no idea how much performance impact it has.
