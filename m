From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ls: init at 0.4.0
Date: Sun, 05 Nov 2023 11:52:03 +0000
Message-ID: <263320.c1793715032@nixpkgs.nixlore.dev>
In-Reply-To: <263320@nixpkgs.nixlore.dev>
References: <263320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263320#issuecomment-1793715032
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the package: I was able to test it successfully with https://github.com/huggingface/llm.nvim. Seems like it breaks on darwin so maybe make it available only for linux ? Also the file could be moved to pkgs/by-name as recommended at https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#readme
