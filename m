From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: don't disable IPC
Date: Sun, 08 Dec 2024 16:12:00 +0000
Message-ID: <360008.c2526202290@nixpkgs.nixlore.dev>
In-Reply-To: <360008@nixpkgs.nixlore.dev>
References: <360008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360008#issuecomment-2526202290
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also had this issue on one of our webservers when upgrading to 24.11. This is a hard to debug breakage, so we should merge and backport this ASAP.
