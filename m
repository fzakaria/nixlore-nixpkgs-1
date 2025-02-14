From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: programs run with steam-run cannot access steam game's tmp files
Date: Fri, 14 Feb 2025 06:54:29 +0000
Message-ID: <381923.c2658420923@nixpkgs.nixlore.dev>
In-Reply-To: <381923@nixpkgs.nixlore.dev>
References: <381923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381923#issuecomment-2658420923
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be better/possible to disable `privateTmp` and bind both containers' /tmp to a different directory on the host instead of the host's /tmp, that way they can share temporary files without effecting the host's?
