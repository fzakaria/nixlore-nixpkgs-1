From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioimaplib: disable flaky test
Date: Thu, 15 May 2025 18:53:47 +0000
Message-ID: <405980.c2884781039@nixpkgs.nixlore.dev>
In-Reply-To: <405980@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980#issuecomment-2884781039
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda My other option would be to disable `doCheck` on Darwin. Thoughts?
