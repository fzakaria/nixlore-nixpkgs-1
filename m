From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.4 -> 0.17.1
Date: Fri, 25 Oct 2024 15:49:32 +0000
Message-ID: <332712.c2438177847@nixpkgs.nixlore.dev>
In-Reply-To: <332712@nixpkgs.nixlore.dev>
References: <332712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332712#issuecomment-2438177847
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing on darwin and aarch64-linux. We should restrict the platform to linux, and try to fix the aarch64-linux tests.
