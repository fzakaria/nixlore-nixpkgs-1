From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: Restrict test execution inside nixosTests for Linux devices
Date: Fri, 04 Oct 2024 16:01:57 +0000
Message-ID: <345722.r2348417476@nixpkgs.nixlore.dev>
In-Reply-To: <345722@nixpkgs.nixlore.dev>
References: <345722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345722#pullrequestreview-2348417476
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. We may as well let the aarch64-darwin test play out (though clearly things are being skipped as desired for the already-finished x86_64-darwin passthru tests) before merging.

Reviewed-by: mattpolzin <mattpolzin@users.noreply.github.com>
