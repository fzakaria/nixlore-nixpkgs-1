From: "kenota" <kenota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGraalvm: fix build on x86_64-darwin
Date: Mon, 30 Dec 2024 14:48:20 +0000
Message-ID: <360254.c2565576035@nixpkgs.nixlore.dev>
In-Reply-To: <360254@nixpkgs.nixlore.dev>
References: <360254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360254#issuecomment-2565576035
X-GitHub-Login: kenota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nathanregner , do you mind backporting this to nixos-24.11 release stable? I was trying to update my darwing setup today and faced this issue with building graalvm. 

According to the [https://github.com/NixOS/nixpkgs/blob/d88425e91ca77d6041fd0c1801012bcbe0fae56b/CONTRIBUTING.md#backporting-changes](Backporting section) you just need to add label `backport release-24.11` and the github actions will create the backport even though this PR is merged.
