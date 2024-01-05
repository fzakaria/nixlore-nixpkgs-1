From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-dap-rr: init at 2024-07-10
Date: Fri, 05 Jan 2024 15:34:23 +0000
Message-ID: <278871.c1878858890@nixpkgs.nixlore.dev>
In-Reply-To: <278871@nixpkgs.nixlore.dev>
References: <278871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278871#issuecomment-1878858890
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you hardcode the path to "rr" then it works. If you add to propagatedBuildInputs, I am not sure what happens. We would need mechanisms to collect dependencies (eg. vim config, see https://github.com/NixOS/nixpkgs/issues/172538) that the neovim wrapper could inspect and build upon
