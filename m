From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Wed, 03 Apr 2024 19:21:55 +0000
Message-ID: <296461.rc1550325952@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1550191779@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1550191779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1550325952
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsolv-with-conda/package.nix b/pkgs/by-name/li/libsolv-with-conda/package.nix

Is this in reference to `libsolv-with-conda`?
If it is, I couldn't add `libsolv-with-conda` to `all-packages` as it's considered a new package and one of the checks was blocking the merge.
