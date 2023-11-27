From: "MrScriptX" <MrScriptX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading the kernel wipes sudo and su pam.d files
Date: Mon, 27 Nov 2023 20:40:16 +0000
Message-ID: <270373.c1828565840@nixpkgs.nixlore.dev>
In-Reply-To: <270373@nixpkgs.nixlore.dev>
References: <270373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270373#issuecomment-1828565840
X-GitHub-Login: MrScriptX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `/etc` should not be modified manually. It's expected that any change to it will be overwritten by the next `nixos-rebuild`.

@dotlambda 

Sorry if I did not explain myself clearly. I did not manually modified those files. The issue is, those files are wrongly modified by NixOS when doing nixos-rebuild. They become empty which is NOT an expected behavior as this will lock the the user out of root user and sudo PERMANENTLY with no possibility of going back.

This is definitely a huge problem.
