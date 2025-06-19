From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: don't set KDF rounds for host keys
Date: Thu, 19 Jun 2025 14:10:54 +0000
Message-ID: <415385.r2943192021@nixpkgs.nixlore.dev>
In-Reply-To: <415385@nixpkgs.nixlore.dev>
References: <415385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415385#pullrequestreview-2943192021
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like this simplification and agree with the rationale. Is there a way to inform users who have set `rounds` that it no longer does anything?
