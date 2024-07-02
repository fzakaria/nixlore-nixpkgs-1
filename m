From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.cfdyndns fails with "missing field `multiple_railguns_allowed` at line 1 column 513"
Date: Tue, 02 Jul 2024 08:29:23 +0000
Message-ID: <323969.c2202309896@nixpkgs.nixlore.dev>
In-Reply-To: <323969@nixpkgs.nixlore.dev>
References: <323969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323969#issuecomment-2202309896
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause seems to be https://github.com/cloudflare/cloudflare-rs/issues/236
