From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Thu, 20 Feb 2025 23:29:19 +0000
Message-ID: <362637.c2672940745@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2672940745
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I was mistaken: the generated cmake files are put inside a directory named `build/` in the source root. So the correct path would be `build/src/node/desktop/CMakeFiles/electron_build.dir/build.make`

(line 150 has the error, the one that ends with `npm run package`)


I have a guess what the problem might be, but seeing the file would help me. (I'll push a commit)
