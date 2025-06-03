From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xchm: enable on darwin
Date: Tue, 03 Jun 2025 05:43:43 +0000
Message-ID: <413448.c2933553846@nixpkgs.nixlore.dev>
In-Reply-To: <413448@nixpkgs.nixlore.dev>
References: <413448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413448#issuecomment-2933553846
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add  `lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle` to `nativeBuildInputs`.
