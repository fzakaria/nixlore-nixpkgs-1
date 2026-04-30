From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmHooks.npmInstallHook: resolve symlinks when copying node_modules
Date: Thu, 30 Apr 2026 15:26:07 +0000
Message-ID: <333759.c4353791051@nixpkgs.nixlore.dev>
In-Reply-To: <333759@nixpkgs.nixlore.dev>
References: <333759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333759#issuecomment-4353791051
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello all,

I am manually removing files and directories in a `postInstall` hook like in here: https://github.com/NixOS/nixpkgs/pull/515092

Is there a better way to achieve this nowadays ?
