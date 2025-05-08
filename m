From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.system-fileio
Date: Thu, 08 May 2025 08:30:09 +0000
Message-ID: <404867.c2862212091@nixpkgs.nixlore.dev>
In-Reply-To: <404867@nixpkgs.nixlore.dev>
References: <404867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404867#issuecomment-2862212091
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this obviously something we have to fix. I guess sterni didn’t realize how many important packages this breaks.

I assume we didn’t catch this because it only affects darwin.
