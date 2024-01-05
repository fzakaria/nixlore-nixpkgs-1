From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-dap-rr: init at 2024-07-10
Date: Fri, 05 Jan 2024 15:23:26 +0000
Message-ID: <278871.c1878843962@nixpkgs.nixlore.dev>
In-Reply-To: <278871@nixpkgs.nixlore.dev>
References: <278871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278871#issuecomment-1878843962
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like this depends at least on nvim-dap. Apparently it can work without telescope. And what about rr ? can it find it ok on nixos ?

Yes indeed. I wonder how to properly add them. Is it right to put them in `dependencies` ?
