From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: WINEPREFIX doesn't auto upgrade due to failing timestamp check
Date: Thu, 20 Jun 2024 22:22:56 +0000
Message-ID: <321334.c2181650641@nixpkgs.nixlore.dev>
In-Reply-To: <321334@nixpkgs.nixlore.dev>
References: <321334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321334#issuecomment-2181650641
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All files in the store have the mtime set as such. So you'd have to use systemd-tmpfiles or something.

Also wouldn't a time in the past lead to always upgrading?
