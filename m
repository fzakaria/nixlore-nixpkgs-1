From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: build image with buildPackages
Date: Tue, 19 Dec 2023 06:42:07 +0000
Message-ID: <275283.c1862207826@nixpkgs.nixlore.dev>
In-Reply-To: <275283@nixpkgs.nixlore.dev>
References: <275283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275283#issuecomment-1862207826
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `ruff` did not splice properly when it was in `nativeBuildInputs`, but does in `depsBuildBuild`. Perhaps something to look into...
