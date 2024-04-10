From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration Tests: Enable again for darwin
Date: Wed, 10 Apr 2024 16:56:04 +0000
Message-ID: <303150.c2048046091@nixpkgs.nixlore.dev>
In-Reply-To: <303150@nixpkgs.nixlore.dev>
References: <303150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303150#issuecomment-2048046091
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius thank you for the quick merge! EDIT: Sorry @K900 merged, thank you. :)

> Some tests does not make sense on some architectures, e.g. BIOS only exist on x86_64.

That is uncontroversial, but this meta field describes the compatibility of the test runner, not the test itself.
