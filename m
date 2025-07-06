From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Sun, 06 Jul 2025 07:36:18 +0000
Message-ID: <326335.c3041105980@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3041105980
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reminder!

Here's what I know of these packages (I'll be updating this comment):

- .NET 7.0
  - [x] avalonia: cc @corngood 
  - [x] vintagestory: Waiting for upstream for new version that already uses a supported .NET, cc @Artturin @GiggleSquid @niraethm @dtomvan, was tracking at https://github.com/NixOS/nixpkgs/issues/360384, PR for RC version: https://github.com/NixOS/nixpkgs/pull/436539
  - [ ] wasabibackend: waiting for review, was tested by one person: https://github.com/NixOS/nixpkgs/pull/361232, cc @mmahut ,
- .NET 6.0
  - [x] eventstore: upstream [updated](https://github.com/kurrent-io/KurrentDB/pull/4046) to .NET 8 and it got rebranded to KurrentDB, https://github.com/NixOS/nixpkgs/pull/436377
  - [x] msbuild: has many reverse dependencies and archived upstream; either switch to Microsoft's version or find another solution, cc @jDanek ; https://github.com/NixOS/nixpkgs/pull/436941
  - [x] networkminer: waiting for review https://github.com/NixOS/nixpkgs/pull/422877, cc @emilytrau
  - [ ] openraPackages.engines.release: next upstream version which is currently packaged as `openraPackages.engines.bleed` will replace it using .NET 8 ? cc @mdarocha, tracking at https://github.com/NixOS/nixpkgs/issues/360335
  - [x] roslyn: cc @corngood, https://github.com/NixOS/nixpkgs/pull/436407
