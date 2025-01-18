From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: repeatable treewides
Date: Sat, 18 Jan 2025 20:45:04 +0000
Message-ID: <346453.c2599870458@nixpkgs.nixlore.dev>
In-Reply-To: <346453@nixpkgs.nixlore.dev>
References: <346453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346453#issuecomment-2599870458
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes to self

* CI doesn't enumerate number of eval failures introduced by a PR, this either has to be done manually or added to CI
* Use/adapt [infinisil/treewide-nixpkgs-reformat-script](https://github.com/infinisil/treewide-nixpkgs-reformat-script) for other treewides such that they don't interfere with currently open and active PRs
