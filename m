From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: fix assertion to actually execute, by moving it outside of mkIf.
Date: Wed, 22 May 2024 14:16:41 +0000
Message-ID: <312210.c2124917511@nixpkgs.nixlore.dev>
In-Reply-To: <312210@nixpkgs.nixlore.dev>
References: <312210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312210#issuecomment-2124917511
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got hit by this assertion, why does it need to exist?

Per convention, module settings are always guarded behind the enable option's value. We usually don't assert this.
