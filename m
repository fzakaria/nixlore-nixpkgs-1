From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-appraiser: init at 0.2.6, vscode-extensions.washan.cargo-appraiser: init at 0.2.2
Date: Sun, 21 Dec 2025 10:22:36 +0000
Message-ID: <410618.c3678667786@nixpkgs.nixlore.dev>
In-Reply-To: <410618@nixpkgs.nixlore.dev>
References: <410618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410618#issuecomment-3678667786
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After building vsix, it might be better to use vscode-utils.buildVscodeExtension.
