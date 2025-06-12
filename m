From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp, darwin.linux-builder: fix DNS resolution using libslirp on MacOS
Date: Thu, 12 Jun 2025 16:09:20 +0000
Message-ID: <398952.c2967437281@nixpkgs.nixlore.dev>
In-Reply-To: <398952@nixpkgs.nixlore.dev>
References: <398952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398952#issuecomment-2967437281
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reverting this patch: https://github.com/NixOS/nixpkgs/pull/416187 because it doesn't solve the problem in all scenarios (namely, when on VPN with IPv4 DNS servers.) Will investigate later; in the meantime, restoring connectivity for the builder.
