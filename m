From: "mhanberg" <mhanberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a custom "source" for buildDotnetGlobalTool
Date: Thu, 29 May 2025 19:01:16 +0000
Message-ID: <412152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412152
X-GitHub-Login: mhanberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`buildDotnetGlobalTool` allows you to package a dotnet package for use locally, and just downloads it from nuget.

At my job, we have an internal tool that is a dotnet package, but is not on Nuget, its on our internal package repository.

You can easily install this outside of Nix with the `--add-source` flag, but there doesn't seem to be a way to configure that using `buildDotnetGlobalTool`

I'm not knowledgeable about the dotnet ecosystem works (the rest of the company uses dotnet, just not my team), so I'm not the sure the best way to go about this from a Nix perspective.

Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412152
