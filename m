From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet restore fails when building a package with dotnet lockfiles
Date: Wed, 09 Oct 2024 13:53:51 +0000
Message-ID: <347310.c2402416780@nixpkgs.nixlore.dev>
In-Reply-To: <347310@nixpkgs.nixlore.dev>
References: <347310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347310#issuecomment-2402416780
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me restore fails, but with a different error `error NU1403: Package content hash validation failed for <package_name>. The package is different than the last restore.`. I use  regular `deps.nix` generated with nuget-to-nix.

@anpin Interesting, I recently updated another dotnet app, regenerated deps.nix, and it builds without any issues. Can you share some details how you got that error?
