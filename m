From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] burpsuite 2025.2.3 -> 2025.4.2, add yechielw as a maintainer
Date: Mon, 12 May 2025 06:48:03 +0000
Message-ID: <406090.c2871078660@nixpkgs.nixlore.dev>
In-Reply-To: <406090@nixpkgs.nixlore.dev>
References: <406090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406090#issuecomment-2871078660
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that in the pass it was always updatred to latest version, ignoring the chanel. should I change the PR to stable?

**On anothe note**.
Based on the new naming standered at [recommendation-for-new-packages-with-multiple-versions](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions), do you think it can be a good idea to split burpsuite veriants into 2 individual packages
`pkgs.burpsuite.community` and `pkgs.burpsuite.pro`?

here is my implementation I use in my personal config to automaitcy upgrade sourcing the latest version from a json file
https://github.com/yechielw/dots/blob/main/work/burpsuite/package.nix 
using the following update script https://github.com/yechielw/dots/blob/main/work/burpsuite/update.sh
