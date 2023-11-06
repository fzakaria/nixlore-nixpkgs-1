From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: fix #264696 and add a regression test
Date: Mon, 06 Nov 2023 22:18:35 +0000
Message-ID: <264882.c1796858976@nixpkgs.nixlore.dev>
In-Reply-To: <264882@nixpkgs.nixlore.dev>
References: <264882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264882#issuecomment-1796858976
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe I have more knowledge but this PR seems a bit more cleaner since `doBackup` basically already implements `filesFromStaticPaths` and `filesFromFile`. And we can add the tests from #264849 in another pr or just rebase it once this one is merged.
