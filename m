From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated Pangolin .cmake files fails to find Eigen
Date: Tue, 23 Jan 2024 12:19:54 +0000
Message-ID: <283026.c1905941983@nixpkgs.nixlore.dev>
In-Reply-To: <283026@nixpkgs.nixlore.dev>
References: <283026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283026#issuecomment-1905941983
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some digging, I found out the issue was related to the project using an old cmake module to find eigen, which would break the files from pangolin, so not related to the package.
