From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyocr: fix non-Linux builds
Date: Wed, 14 Feb 2024 17:31:16 +0000
Message-ID: <288455.c1944289635@nixpkgs.nixlore.dev>
In-Reply-To: <288455@nixpkgs.nixlore.dev>
References: <288455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288455#issuecomment-1944289635
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you make the decision of including cuneiform support depending on an argument (which defaults to isLinux) ? this makes it possible to use .override to change support.
