From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Thu, 01 May 2025 02:52:02 +0000
Message-ID: <351093.c2843966234@nixpkgs.nixlore.dev>
In-Reply-To: <351093@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#issuecomment-2843966234
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Sorry, I was grumpy because I needed to burn a CD last minute. In order to write CD's, you need the suid wrappers that were removed from the module. I had to add them to my config. Were those removed because of the security concern? Does anyone know a way to use authenticate with polkit or kauth stuff instead? I tried adding kauth to my user packages and it had no effect.
