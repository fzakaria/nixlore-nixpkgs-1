From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio-client: 2025-04-16T18-13-26Z -> 2025-05-21T01-59-54Z
Date: Thu, 05 Jun 2025 03:39:43 +0000
Message-ID: <413167.c2942635039@nixpkgs.nixlore.dev>
In-Reply-To: <413167@nixpkgs.nixlore.dev>
References: <413167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413167#issuecomment-2942635039
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, this broke at least five more tests that were using this removed call.

Fixed in [`3fdac78` (#414119)](https://github.com/NixOS/nixpkgs/pull/414119/commits/3fdac78c28427afd3d2a52872439999d4e06d870)
