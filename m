From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: failed to restart sysinit-reactivation.target
Date: Fri, 28 Feb 2025 23:04:31 +0000
Message-ID: <378535.c2691691577@nixpkgs.nixlore.dev>
In-Reply-To: <378535@nixpkgs.nixlore.dev>
References: <378535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378535#issuecomment-2691691577
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp @diogotcorreia seems logical to me. The original values were just reflected to what works for most cases, starting with the switch-test nixos VM test, so fine if we deviate from it to work in more scenarios. @diogotcorreia can you PR your change?
