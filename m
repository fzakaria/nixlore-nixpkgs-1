From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpuctypes: init at unstable-2023-11-26
Date: Fri, 12 Jan 2024 13:21:47 +0000
Message-ID: <278187.c1889191667@nixpkgs.nixlore.dev>
In-Reply-To: <278187@nixpkgs.nixlore.dev>
References: <278187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278187#issuecomment-1889191667
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing, these paths are still required it seems, the final application that's using this library just needs to set `HIP_PATH`, so this should be in a mergeable state now.
