From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration Tests: Enable again for darwin
Date: Wed, 10 Apr 2024 16:52:37 +0000
Message-ID: <303150.c2048039364@nixpkgs.nixlore.dev>
In-Reply-To: <303150@nixpkgs.nixlore.dev>
References: <303150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303150#issuecomment-2048039364
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests does not make sense on some architectures, e.g. BIOS only exist on x86_64.
