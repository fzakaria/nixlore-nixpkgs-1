From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Wed, 16 Apr 2025 00:12:04 +0000
Message-ID: <394028.c2807826315@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#issuecomment-2807826315
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@networkException Yes, it reverted changes that needed not be reverted. You claimed it was breaking when the solution was the thing you removed, the `.package` option like in every other `programs.` option. You should have waited for more review. And now you're overcomplicating this one.
