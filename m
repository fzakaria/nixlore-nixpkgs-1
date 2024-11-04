From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: disable tests on x86_64-darwin
Date: Mon, 04 Nov 2024 04:17:43 +0000
Message-ID: <353485.c2453799114@nixpkgs.nixlore.dev>
In-Reply-To: <353485@nixpkgs.nixlore.dev>
References: <353485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353485#issuecomment-2453799114
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not be disabling failing tests, that doesn't fix the problem it just ignores it.
