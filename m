From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.leetcode-nvim: init at 2024-06-27
Date: Mon, 14 Oct 2024 07:42:17 +0000
Message-ID: <340378.c2410304852@nixpkgs.nixlore.dev>
In-Reply-To: <340378@nixpkgs.nixlore.dev>
References: <340378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340378#issuecomment-2410304852
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it does fail without `plenary.nvim`:

Ok, so it looks like transitive dependencies are indeed broken. cc @teto
