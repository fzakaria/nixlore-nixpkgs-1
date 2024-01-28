From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: add new dependencies for bundled enterprise modules
Date: Sun, 28 Jan 2024 18:29:30 +0000
Message-ID: <281440.c1913683608@nixpkgs.nixlore.dev>
In-Reply-To: <281440@nixpkgs.nixlore.dev>
References: <281440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281440#issuecomment-1913683608
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks aarch64-darwin as `net-snmp` is only available on linux.
