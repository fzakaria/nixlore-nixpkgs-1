From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: apply patches for recently disclosed vulnerabilities
Date: Tue, 16 Jan 2024 22:39:53 +0000
Message-ID: <281405.c1894635765@nixpkgs.nixlore.dev>
In-Reply-To: <281405@nixpkgs.nixlore.dev>
References: <281405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281405#issuecomment-1894635765
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch for CVE-2022-36763 does not apply cleanly (it looks like it conflicts with the patch for the PixieFail vulns). Patch for CVE-2022-36765 attached to the ticket does not seem like the final version and is incorrectly formatted.
