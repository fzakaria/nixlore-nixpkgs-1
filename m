From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtiofsd: 1.10.1 -> 1.11.0
Date: Wed, 26 Jun 2024 21:00:08 +0000
Message-ID: <318442.c2192618712@nixpkgs.nixlore.dev>
In-Reply-To: <318442@nixpkgs.nixlore.dev>
References: <318442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318442#issuecomment-2192618712
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now have Cloud Hypervisor 40 in Nixpkgs, which is compatible with this version of virtiofsd.  QEMU always was, and crosvm didn't work with virtiofsd before, so there's no need to wait for that.  @astro can you check any other VMMs you care about?
