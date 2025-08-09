From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service configuration for keyd is missing CAP_SETGID
Date: Sat, 09 Aug 2025 12:15:29 +0000
Message-ID: <290161.c3170666686@nixpkgs.nixlore.dev>
In-Reply-To: <290161@nixpkgs.nixlore.dev>
References: <290161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290161#issuecomment-3170666686
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just faced problems with keyd. At first it cannot find keyd group so I created the keyd group in my nixos configuration. Then this issue
