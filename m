From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab fails to create backups
Date: Mon, 30 Oct 2023 16:37:09 +0000
Message-ID: <264392.c1785605330@nixpkgs.nixlore.dev>
In-Reply-To: <264392@nixpkgs.nixlore.dev>
References: <264392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264392#issuecomment-1785605330
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird since the nixos test also includes doing a backup and restoring it. Can you maybe use this to isolate the difference between your setup and the nixos test?
