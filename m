From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add package s3scanner
Date: Fri, 05 Jan 2024 06:15:53 +0000
Message-ID: <278854.r1805392664@nixpkgs.nixlore.dev>
In-Reply-To: <278854@nixpkgs.nixlore.dev>
References: <278854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278854#pullrequestreview-1805392664
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The diff looks mostly fine other than the requested additions and the previously mentioned commit issue.

Though, you need to add this package in [`pkgs/top-level/all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix) so that it can be visible to nixpkgs.

However, I would recommend moving this to `pkgs/by-name/s3/s3scanner/package.nix`. Read about this convention [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#readme).
