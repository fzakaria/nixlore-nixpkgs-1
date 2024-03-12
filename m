From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] citrix_workspace: 23.11.0.82 -> 24.2.0.65; remove EOL versions
Date: Tue, 12 Mar 2024 14:07:28 +0000
Message-ID: <294920.c1991736965@nixpkgs.nixlore.dev>
In-Reply-To: <294920@nixpkgs.nixlore.dev>
References: <294920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294920#issuecomment-1991736965
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense, I missed that earlier. I guess I should add a check for the version to mark it unsupported beyond 23.11 in the derivation itself, then.
