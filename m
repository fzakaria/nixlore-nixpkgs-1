From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark can't capture packets when running as normal user
Date: Sat, 20 Jul 2024 16:22:58 +0000
Message-ID: <327368.c2241197962@nixpkgs.nixlore.dev>
In-Reply-To: <327368@nixpkgs.nixlore.dev>
References: <327368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327368#issuecomment-2241197962
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, this works for me on unstable and I don't see any relevant changes to the wireshark module since the 24.05 release. What is the result of `which dumpcap` on your system and does `/run/wrappers/bin/dumpcap` exist?
