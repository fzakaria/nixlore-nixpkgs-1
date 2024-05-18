From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] step-ca: Set version in ldflags so this is correctly displayed in startup
Date: Sat, 18 May 2024 17:27:07 +0000
Message-ID: <312626.r2064794995@nixpkgs.nixlore.dev>
In-Reply-To: <312626@nixpkgs.nixlore.dev>
References: <312626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312626#pullrequestreview-2064794995
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Could you add a test to validate that the version is always outputted so that should the ldflags need to change in the future we are alerted?
