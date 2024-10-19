From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdl: 2023.11.26 -> 2024.08.15.1
Date: Sat, 19 Oct 2024 21:34:50 +0000
Message-ID: <349860.c2424222648@nixpkgs.nixlore.dev>
In-Reply-To: <349860@nixpkgs.nixlore.dev>
References: <349860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349860#issuecomment-2424222648
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split your changes into "migrate to pkgs/by-name", "nixfmt-rfs-style reformat" and "update" commits:
https://github.com/NixOS/nixpkgs/blob/86c19dd026cd371140b6a5b9f7e6188830ee2621/CONTRIBUTING.md?plain=1#L497

Makes it easier to review too ;)
