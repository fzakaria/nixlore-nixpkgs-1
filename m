From: "schphe" <schphe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: timeout
Date: Tue, 25 Mar 2025 05:30:16 +0000
Message-ID: <307462.c2750133149@nixpkgs.nixlore.dev>
In-Reply-To: <307462@nixpkgs.nixlore.dev>
References: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-2750133149
X-GitHub-Login: schphe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've solved this issue by setting `networking.firewall.checkReversePath = "loose";`
