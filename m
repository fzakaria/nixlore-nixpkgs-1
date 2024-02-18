From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel-rust: init at 9.2.2
Date: Sun, 18 Feb 2024 09:58:31 +0000
Message-ID: <289652.c1951060938@nixpkgs.nixlore.dev>
In-Reply-To: <289652@nixpkgs.nixlore.dev>
References: <289652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289652#issuecomment-1951060938
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether hijacking the name is a good idea. Judging from a quick look at the new readme of wstunnel, the command line options are partially compatible (for instance -L remains the same), so scripts using wstunnel might break in unexpected ways a while after the update. IMO the best approach to this situation would be to first merge this PR, and then remove the old package and rewire the wstunnel module to the new version in a separate PR.
