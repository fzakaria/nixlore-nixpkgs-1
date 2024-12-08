From: "jon-zuka" <jon-zuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Blender Extensions
Date: Sun, 08 Dec 2024 19:56:31 +0000
Message-ID: <363152.c2526354618@nixpkgs.nixlore.dev>
In-Reply-To: <363152@nixpkgs.nixlore.dev>
References: <363152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363152#issuecomment-2526354618
X-GitHub-Login: jon-zuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the vscode derivation I read:

```
# Vscode and variants allow for users to download and use extensions
# which often include the usage of pre-built binaries.
# This has been an on-going painpoint for many users, as
# a full extension update cycle has to be done through nixpkgs
# in order to create or update extensions.
# See: #83288 #91179 #73810 #41189
#
# buildFHSEnv allows for users to use the existing vscode
# extension tooling without significant pain.
```
  
Maybe we will need something similar for blender to support extensions.
  
I am currently also involved with UnrealEngine 5, and I am using a FHS environment, because I was not able to build it with nix.
  
Maybe we will have to build FHS environments for software that are too complex and move too fast for nix to keep up.  Provide a convenient way for users to use extensions that are not meant for the Nix world.

I will be exploring this topic more and maybe I can contribute once I have found a workable solution.
