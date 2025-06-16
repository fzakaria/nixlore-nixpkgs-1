From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: 5.25.0.10024 -> 5.26.2.10099
Date: Mon, 16 Jun 2025 09:20:09 +0000
Message-ID: <417113.c2975745258@nixpkgs.nixlore.dev>
In-Reply-To: <417113@nixpkgs.nixlore.dev>
References: <417113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417113#issuecomment-2975745258
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you rebase and retarget this PR at release-25.05? Then we can ship the update there too, as we likely won't backport the source build PR (at least in my book that counts as a breaking change that should not be backported).
