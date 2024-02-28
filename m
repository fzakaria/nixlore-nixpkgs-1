From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.11] mealie: init at 1.2.0
Date: Wed, 28 Feb 2024 16:13:16 +0000
Message-ID: <292081.c1969327685@nixpkgs.nixlore.dev>
In-Reply-To: <292081@nixpkgs.nixlore.dev>
References: <292081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292081#issuecomment-1969327685
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just the backport of your initial PR. Anything done in here will only affect 23.11 and no future release.

Do your cleanup in a new PR against master and we can then simply backport that aswell. After this PR, all that would require is adding the backport label.
