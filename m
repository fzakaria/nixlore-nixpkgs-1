From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: disable shellcheck on 32-bit ARM
Date: Wed, 08 Nov 2023 18:59:39 +0000
Message-ID: <266298.c1802477888@nixpkgs.nixlore.dev>
In-Reply-To: <266298@nixpkgs.nixlore.dev>
References: <266298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266298#issuecomment-1802477888
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shellcheck-minimal actually isn't broken, only shellcheck is, closing this
