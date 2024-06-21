From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: add systemd-getty-generator
Date: Fri, 21 Jun 2024 02:34:48 +0000
Message-ID: <321358.c2181870007@nixpkgs.nixlore.dev>
In-Reply-To: <321358@nixpkgs.nixlore.dev>
References: <321358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321358#issuecomment-2181870007
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced this actually fixes the issue, it looks like the generator does indeed run from the compiled-in directory mentioned above.
