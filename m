From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "opentelemetry-collector-contrib: 0.110.0 -> 0.112.0"
Date: Tue, 19 Nov 2024 16:42:49 +0000
Message-ID: <357322.r2446036821@nixpkgs.nixlore.dev>
In-Reply-To: <357322@nixpkgs.nixlore.dev>
References: <357322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357322#pullrequestreview-2446036821
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ok, 0.110.0 still works.

Maybe add a postInstallCheck to see if the binary exists?

Reviewed-by: zimbatm <zimbatm@users.noreply.github.com>
