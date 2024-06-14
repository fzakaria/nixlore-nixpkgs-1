From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama: only sometimes running on GPU
Date: Fri, 14 Jun 2024 08:39:09 +0000
Message-ID: <319303.c2167542592@nixpkgs.nixlore.dev>
In-Reply-To: <319303@nixpkgs.nixlore.dev>
References: <319303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319303#issuecomment-2167542592
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, agreed, if that's how `powerManagement.powerUpCommands` works that would seem to be the right place. Unfortunately, ollama just moved itself to CPU just after a longer pause, without reboot or suspend. It seems to just happen randomly all the time
