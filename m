From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Yuzu: Only compile with -msse4.1 if on x64
Date: Thu, 29 Feb 2024 06:42:24 +0000
Message-ID: <292167.c1970504895@nixpkgs.nixlore.dev>
In-Reply-To: <292167@nixpkgs.nixlore.dev>
References: <292167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292167#issuecomment-1970504895
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also want to be checking `hostPlatform`, not `targetPlatform`.
