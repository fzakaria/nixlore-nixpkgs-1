From: "carlocab" <carlocab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix dylib loading
Date: Fri, 22 Nov 2024 06:46:42 +0000
Message-ID: <357951.c2492983886@nixpkgs.nixlore.dev>
In-Reply-To: <357951@nixpkgs.nixlore.dev>
References: <357951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357951#issuecomment-2492983886
X-GitHub-Login: carlocab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to use `install_name_tool` at all: #358079
