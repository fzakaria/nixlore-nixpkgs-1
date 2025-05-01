From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] banana-accounting: 10.0.12 -> 10.1.24
Date: Thu, 01 May 2025 21:27:25 +0000
Message-ID: <399035.c2845819064@nixpkgs.nixlore.dev>
In-Reply-To: <399035@nixpkgs.nixlore.dev>
References: <399035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399035#issuecomment-2845819064
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to work, but we could also improve it: please link $out/opt/banana-accounting/usr/share/icons/ to $out/share/icons/ and $out/opt/banana-accounting/usr/share/applications/ to $out/share/applications/
