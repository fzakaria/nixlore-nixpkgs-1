From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 6.16.0-rc1 -> 6.16.0-rc2
Date: Wed, 18 Jun 2025 07:28:19 +0000
Message-ID: <417182.c2983015219@nixpkgs.nixlore.dev>
In-Reply-To: <417182@nixpkgs.nixlore.dev>
References: <417182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417182#issuecomment-2983015219
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a kernel issue, something in your config is adding a dependency on that module which no longer exists.
