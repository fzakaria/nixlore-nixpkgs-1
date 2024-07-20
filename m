From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark can't capture packets when running as normal user
Date: Sat, 20 Jul 2024 07:05:51 +0000
Message-ID: <327368.c2240969613@nixpkgs.nixlore.dev>
In-Reply-To: <327368@nixpkgs.nixlore.dev>
References: <327368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327368#issuecomment-2240969613
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe (basing on code) `dumpcap` should be first found in PATH in `/run/wrappers` directory and there the binary/script/wrapper should be owned by wireshark group and have those needed caps set.
