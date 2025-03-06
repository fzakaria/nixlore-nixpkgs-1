From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squid: 6.13 -> 7.0.1
Date: Thu, 06 Mar 2025 10:39:06 +0000
Message-ID: <384972.c2703463733@nixpkgs.nixlore.dev>
In-Reply-To: <384972@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972#issuecomment-2703463733
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review of the vulnerabilities, it seems they are still some remaining. I've undone the removal of the `knownVulnerabilities` attribute for now, let's hope the rest gets fixed in the next squid releases.
