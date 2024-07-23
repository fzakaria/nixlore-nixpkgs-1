From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsad: init at 22.10.0
Date: Tue, 23 Jul 2024 14:45:50 +0000
Message-ID: <319034.r2194214818@nixpkgs.nixlore.dev>
In-Reply-To: <319034@nixpkgs.nixlore.dev>
References: <319034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319034#pullrequestreview-2194214818
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-consider what belongs to build time and run time.
Is a NixOS module missing for this 'service'?

Alter values of write references for the nix store that should refer to host file system. (Such as pid, logs, socks, etc.)
