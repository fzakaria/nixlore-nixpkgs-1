From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 22:44:22 +0000
Message-ID: <296461.rc1563301135@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1550191779@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1550191779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1563301135
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsolv-with-conda/package.nix b/pkgs/by-name/li/libsolv-with-conda/package.nix

> Naive question: Why not just turn on conda support all the time?

No reason other than I didn't know if it was ok to make that the new default. 
If I do change it, is there anything else that needs changing, like a mention in the release notes?
