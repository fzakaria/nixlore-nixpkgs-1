From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 22:11:23 +0000
Message-ID: <307068.c2201165010@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2201165010
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you consider splitting autoPatchelfHook changes in a separate PR ? Having both merged is going to make this one hard to merge and to test. I could easily iterate on a separate PR and contribute to the autoPatchelf changes.
