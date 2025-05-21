From: "ezrizhu" <ezrizhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Wed, 21 May 2025 18:28:09 +0000
Message-ID: <377334.c2898864976@nixpkgs.nixlore.dev>
In-Reply-To: <377334@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#issuecomment-2898864976
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perhaps put the below text in the commit msg?.
```
* Broken symlinks: nixpkgs build now checks for broken symlinks, this PR
  adds all the relevant directories back to the out dir so all symlinks
  are intact.
* Missing npm: wrangler specifies an older of pnpm than the one in
  pnpm_9 as used in the build process, this PR patches the package.json
  to use the pnpm version that is currently present in the build
  environment, this way when we update pnpm_9 again wrangler will still
  build.
```
