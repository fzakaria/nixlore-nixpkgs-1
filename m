From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 23.3.13.6 -> 23.8.4.69
Date: Sun, 12 Nov 2023 10:47:51 +0000
Message-ID: <263026.c1807088930@nixpkgs.nixlore.dev>
In-Reply-To: <263026@nixpkgs.nixlore.dev>
References: <263026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263026#issuecomment-1807088930
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my view the benefit from sticking to an LTS version is that we can provide security updates on a NixOS release channel without breaking applications.
But in the end it's probably going to require multiple attributes pointing to multiple versions, and the security updates thing only really works if we always have the latest LTS version right before our branchoff, which in this case we don't (it doesn't build).
