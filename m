From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roadrunner: 2024.3.5 -> 2025.1.1
Date: Fri, 02 May 2025 04:51:02 +0000
Message-ID: <403311.c2846308726@nixpkgs.nixlore.dev>
In-Reply-To: <403311@nixpkgs.nixlore.dev>
References: <403311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403311#issuecomment-2846308726
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it might need `__darwinAllowLocalNetworking = true;` for the test suite
