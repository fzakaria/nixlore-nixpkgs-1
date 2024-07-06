From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Sat, 06 Jul 2024 07:50:01 +0000
Message-ID: <318599.c2211696996@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2211696996
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While already problematic when taken separately, both of these flaws combined allowed any local user to execute any program as root on the machine.

Thank you for your work on fixing this vulnerability!

Are there any plans to issue a security advisory of some kind for users that outlines the risk they’ve been exposed to, perhaps after this is fixed on stable? I would be willing to help out if people think it’s desirable and nothing has been drafted yet.
