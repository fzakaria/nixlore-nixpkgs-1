From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Sat, 30 Nov 2024 22:23:47 +0000
Message-ID: <359451.c2509403334@nixpkgs.nixlore.dev>
In-Reply-To: <359451@nixpkgs.nixlore.dev>
References: <359451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359451#issuecomment-2509403334
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rebuild amount doesn't justify staging.

OfBorg's rebuild count isn't accurate. It's approximately 800 cumulative rebuilds (a few weeks ago; not much has changed since then, just a few leaf packages being dropped, unless I missed a larger drop of a non-leaf package): https://github.com/NixOS/nixpkgs/pull/357162#issuecomment-2487717647
