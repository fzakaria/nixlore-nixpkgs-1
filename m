From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sledtool: init at 0.1.3
Date: Sun, 08 Mar 2026 01:14:05 +0000
Message-ID: <398402.c4017846444@nixpkgs.nixlore.dev>
In-Reply-To: <398402@nixpkgs.nixlore.dev>
References: <398402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398402#issuecomment-4017846444
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and removed `useFetchCargoVendor = true;` (which caused an eval warning, as it's the default now).
