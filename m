From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Thu, 13 Feb 2025 03:25:20 +0000
Message-ID: <368391.c2655370112@nixpkgs.nixlore.dev>
In-Reply-To: <368391@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#issuecomment-2655370112
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now leaks Chromium into the closure of literally every single thing that depends on Playwright, which is bad.
