From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.39.10 -> 1.39.11
Date: Thu, 21 Dec 2023 09:26:06 +0000
Message-ID: <275597.c1865929211@nixpkgs.nixlore.dev>
In-Reply-To: <275597@nixpkgs.nixlore.dev>
References: <275597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275597#issuecomment-1865929211
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe just updating the SDK version should work

Thank you for pointing this out !
However I am not familiar with the dotnet ecosystem.
I tried to manually update `sdk_6_0` to `sdk_8_0` but now it is failing when updating the deps file:
```
Succesfully restored project
Writing lockfile...
usage: xq [-h] [--xml-output] [--xml-item-depth 123] [--xml-dtd]
          [--xml-root XML_ROOT] [--xml-force-list ELT] [--in-place]
          [--version]
          [jq_filter] [files ...]
xq: error: argument files: can't open '3.0.0/cake.tool.nuspec': [Errno 2] No such file or directory: '3.0.0/cake.tool.nuspec'
```
