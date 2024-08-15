From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wezterm
Date: Thu, 15 Aug 2024 22:57:50 +0000
Message-ID: <334650.c2292424051@nixpkgs.nixlore.dev>
In-Reply-To: <334650@nixpkgs.nixlore.dev>
References: <334650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334650#issuecomment-2292424051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their matrix channel hinted me at a potential wgpu issue. For me setting ``front_end = "WebGpu"`` worked around this.
