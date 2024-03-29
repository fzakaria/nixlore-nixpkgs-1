From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Fri, 29 Mar 2024 19:43:32 +0000
Message-ID: <300028.c2027668527@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027668527
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is certainly no implicit trust in previous versions. The backdoor was found in the 5.6.x series, and many distros have agreed that going back to 5.4.6 is the reasonable choice for now. We are also operating under the assumption that NixOS 23.11, shipping 5.4.4, is likely safe.

The changes to the repository will certainly be scrutinized going forward, and when further problems are found we'll deal with them as needed.
