From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebangs` fails for paths located in `/nix/store` on sandboxed Darwin
Date: Tue, 19 Nov 2024 18:36:09 +0000
Message-ID: <343576.c2486464619@nixpkgs.nixlore.dev>
In-Reply-To: <343576@nixpkgs.nixlore.dev>
References: <343576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343576#issuecomment-2486464619
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this with sandbox enabled on darwin trying to build `update-python-libraries`.
