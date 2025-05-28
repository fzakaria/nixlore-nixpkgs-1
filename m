From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch CVE-2025-4947 and CVE-2025-5025 for WolfSSL backend
Date: Wed, 28 May 2025 12:58:39 +0000
Message-ID: <411667.c2916222510@nixpkgs.nixlore.dev>
In-Reply-To: <411667@nixpkgs.nixlore.dev>
References: <411667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411667#issuecomment-2916222510
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's make sure to backport https://github.com/curl/curl/pull/17475 unless 8.14.1 is tagged by the time we are ready for review here
