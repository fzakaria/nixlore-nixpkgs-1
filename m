From: "denibertovic" <denibertovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubelet: unable to initialize unpacker: no unpack platforms defined: invalid argument
Date: Mon, 30 Jun 2025 16:53:29 +0000
Message-ID: <414683.c3019986350@nixpkgs.nixlore.dev>
In-Reply-To: <414683@nixpkgs.nixlore.dev>
References: <414683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414683#issuecomment-3019986350
X-GitHub-Login: denibertovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@EmilCh @scvalex I can confirm that the fix worked for me. (Also confirming that **both** are necessary: bumping containerd to 2.1.3. and the above virtualisation.containerd.settings.plugins snippet.) Thanks. 👍
