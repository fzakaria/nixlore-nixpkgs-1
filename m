From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfp: fix build
Date: Thu, 31 Oct 2024 13:34:40 +0000
Message-ID: <352340.c2449858441@nixpkgs.nixlore.dev>
In-Reply-To: <352340@nixpkgs.nixlore.dev>
References: <352340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352340#issuecomment-2449858441
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After re-reviewing it, I think this approach is not a mistake. First, as distutils has been removed upstream, if we add distutils at this time, it's not a bad fix, but we will most likely miss it during the next upgrade. Second, although upstream fixed it in a commit, there is a conflict in the hunk of the same file as this patch, so excludes cannot be used.
