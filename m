From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with `security.enableWrappers = false`
Date: Wed, 01 Jan 2025 01:49:38 +0000
Message-ID: <369441.c2566797530@nixpkgs.nixlore.dev>
In-Reply-To: <369441@nixpkgs.nixlore.dev>
References: <369441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369441#issuecomment-2566797530
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason we don't just take `unix_chkpwd` from `$PATH`? That way it'd work both ways without modifications necessary.
