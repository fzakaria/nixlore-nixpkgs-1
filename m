From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nebula: Systemd Service cannot access key file [permission denied] making module unusable
Date: Fri, 04 Apr 2025 19:25:04 +0000
Message-ID: <396108.c2779570832@nixpkgs.nixlore.dev>
In-Reply-To: <396108@nixpkgs.nixlore.dev>
References: <396108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396108#issuecomment-2779570832
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where are you putting the key? We have NixOS tests for it, even with the sandboxing it should work.
