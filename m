From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/actual: explicitly create user and group
Date: Sun, 22 Jun 2025 07:53:21 +0000
Message-ID: <418909.c2994017292@nixpkgs.nixlore.dev>
In-Reply-To: <418909@nixpkgs.nixlore.dev>
References: <418909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418909#issuecomment-2994017292
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as NyCode already pointed out, this breaks existing installations. Usually we prefer DynamicUser where possible to save system uids. What is the rationale for this change?
