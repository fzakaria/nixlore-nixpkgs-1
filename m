From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermostLatest: 10.7.1 -> 10.8.0
Date: Thu, 15 May 2025 10:27:53 +0000
Message-ID: <404615.c2883332855@nixpkgs.nixlore.dev>
In-Reply-To: <404615@nixpkgs.nixlore.dev>
References: <404615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404615#issuecomment-2883332855
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No security updates, will backport if one comes up.

Appears to fix MMSA-2025-00448 (medium), fix is also available in 10.7.2 if needed.
