From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] duplicity: disable test_black due to Black version conflict
Date: Mon, 24 Mar 2025 13:57:05 +0000
Message-ID: <392712.c2748222864@nixpkgs.nixlore.dev>
In-Reply-To: <392712@nixpkgs.nixlore.dev>
References: <392712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392712#issuecomment-2748222864
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tanya1866 I think it makes sense to backport this, even if `black` might not be updated to 25+.
