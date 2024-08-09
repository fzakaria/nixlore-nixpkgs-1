From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soft-serve: 0.7.4 -> 0.7.6
Date: Fri, 09 Aug 2024 10:00:22 +0000
Message-ID: <331386.c2277594644@nixpkgs.nixlore.dev>
In-Reply-To: <331386@nixpkgs.nixlore.dev>
References: <331386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331386#issuecomment-2277594644
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes [CVE-2024−41956](https://nvd.nist.gov/vuln/detail/CVE-2024-41956) which is a [remote code execution vulnerability](https://i.blackhat.com/BH-US-24/Presentations/REVISED02-US24_Moore_Secure_Shells_in_Shambles_Wednesday.pdf#page=72).
