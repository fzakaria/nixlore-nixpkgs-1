From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Tue, 19 Nov 2024 10:48:49 +0000
Message-ID: <327063.c2485347941@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2485347941
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question: How would you handle cases where you need to build a cargo subproject (not the whole workspace)? But upstream only has Cargo.lock on the root, no Cargo.lock is in the subproject root.

`buildAndTestSubdir` is probably what you're looking for
