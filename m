From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Enable CURL so llvm-symbolizer supports debuginfod lookups
Date: Sun, 25 Aug 2024 02:41:59 +0000
Message-ID: <336550.c2308629778@nixpkgs.nixlore.dev>
In-Reply-To: <336550@nixpkgs.nixlore.dev>
References: <336550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336550#issuecomment-2308629778
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preventing use of curl in the Darwin bootstrap is intentional. Putting it in the bootstrap means curl updates cause a whole rebuild of Darwin.
