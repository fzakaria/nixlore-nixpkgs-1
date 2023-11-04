From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: 23.08.0 -> 23.11.0
Date: Sat, 04 Nov 2023 14:06:20 +0000
Message-ID: <264817.c1793453031@nixpkgs.nixlore.dev>
In-Reply-To: <264817@nixpkgs.nixlore.dev>
References: <264817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264817#issuecomment-1793453031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though it looks like PCRE might have been [mistakenly added](https://github.com/NixOS/nixpkgs/pull/127832) to suppress this warning at the time GLib used PCRE 1. It does not appear to be needed by Poppler.
