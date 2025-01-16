From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add udev to the JNA library path
Date: Thu, 16 Jan 2025 08:17:36 +0000
Message-ID: <358670.r2555086338@nixpkgs.nixlore.dev>
In-Reply-To: <358670@nixpkgs.nixlore.dev>
References: <358670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358670#pullrequestreview-2555086338
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this by building gradle from this branch and running a build with `gradle build --scan`. The error message about udev is not present anymore after this changes.

Reviewed-by: britter <britter@users.noreply.github.com>
