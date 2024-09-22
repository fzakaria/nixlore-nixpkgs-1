From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA proprietary drivers fail on Wayland with the latest Linux kernel in NixOS unstable (24.11)
Date: Sun, 22 Sep 2024 19:19:52 +0000
Message-ID: <343774.c2366925943@nixpkgs.nixlore.dev>
In-Reply-To: <343774@nixpkgs.nixlore.dev>
References: <343774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343774#issuecomment-2366925943
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you use `journalctl -b-<no>` to check your system logs of previous boots to see if there was something related to sddm in there? Unless there is an error logged somewhere I'm not sure where to start looking.
