From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma,prisma-engines: 6.0.1 -> 6.3.0
Date: Fri, 24 Jan 2025 18:18:35 +0000
Message-ID: <376285.c2613128935@nixpkgs.nixlore.dev>
In-Reply-To: <376285@nixpkgs.nixlore.dev>
References: <376285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376285#issuecomment-2613128935
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also revert the formatting changes (or format the files with nixfmt)? CI is currently failing because of them: https://github.com/NixOS/nixpkgs/actions/runs/12942565894/job/36100520652?pr=376285
