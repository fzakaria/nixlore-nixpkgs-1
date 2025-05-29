From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlMinimal: 8.13.0 -> 8.14.0
Date: Thu, 29 May 2025 08:26:04 +0000
Message-ID: <411836.c2918690667@nixpkgs.nixlore.dev>
In-Reply-To: <411836@nixpkgs.nixlore.dev>
References: <411836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411836#issuecomment-2918690667
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably should go into staging-25.05.

24.11 is still on curl 8.12.1 so will need to be manually backported (not sure if we usually do that, if so feel free to add the staging-24.11 tag but I wasn't sure since we didn't go to 8.13 there)
