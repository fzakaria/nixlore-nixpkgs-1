From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: python3.12-torch is marked as broken, refusing to evaluate.
Date: Wed, 26 Feb 2025 20:07:39 +0000
Message-ID: <379354.c2686079189@nixpkgs.nixlore.dev>
In-Reply-To: <379354@nixpkgs.nixlore.dev>
References: <379354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379354#issuecomment-2686079189
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your issue will be fixed by https://github.com/NixOS/nixpkgs/pull/367695 , I've built it locally with rocmSupport=true and it worked. Though good luck trying to build it, I barely managed it with 96 cores and 300Gb RAM in total. RAM is critical, cores are not.
