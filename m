From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Clean up data writers
Date: Tue, 24 Oct 2023 11:22:18 +0000
Message-ID: <263096.c1777015845@nixpkgs.nixlore.dev>
In-Reply-To: <263096@nixpkgs.nixlore.dev>
References: <263096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263096#issuecomment-1777015845
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`writers.writeJSON` still seems more ergonomic to use than `(pkgs.format.json {}).generate`.
