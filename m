From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi fails to render webpage in Wayland
Date: Thu, 09 May 2024 03:20:27 +0000
Message-ID: <310265.c2101860985@nixpkgs.nixlore.dev>
In-Reply-To: <310265@nixpkgs.nixlore.dev>
References: <310265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310265#issuecomment-2101860985
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://vivaldi.com/blog/desktop/minor-update-three-6-7/ it's somewhere between 124.0.6367.90 and 124.0.6367.166, so probably this issue: #306010.
Anything below 124.0.6367.118 has the broken handling.

Basically this will probably be fixed on the next update.
