From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/waagent: init module
Date: Mon, 20 Jan 2025 13:31:12 +0000
Message-ID: <362101.c2602436504@nixpkgs.nixlore.dev>
In-Reply-To: <362101@nixpkgs.nixlore.dev>
References: <362101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362101#issuecomment-2602436504
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already add openssl to the $PATH of waagent. Ideally we can patch waagent source to pick it up from there.
