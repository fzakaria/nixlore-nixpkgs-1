From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 17:11:03 +0000
Message-ID: <296134.c2040281755@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040281755
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI there's `maintainers/scripts/update-dotnet-lockfiles.nix`, which we should test with any major changes to nuget-to-nix.  You may need to run it with `NIXPKGS_ALLOW_INSECURE=1`.

It will likely cause changes to the existing lockfiles, so you can always run it before and after the script changes to compare.
