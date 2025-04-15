From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoind: 28.1 -> 29.0
Date: Tue, 15 Apr 2025 14:08:27 +0000
Message-ID: <398586.c2805256870@nixpkgs.nixlore.dev>
In-Reply-To: <398586@nixpkgs.nixlore.dev>
References: <398586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398586#issuecomment-2805256870
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZMQ isn't compiled in anymore since it's now opt-in with `-DWITH_ZMQ=ON`. See https://x.com/hhebasto/status/1911779596451578196 and https://github.com/bitcoin/bitcoin/issues/32258#issuecomment-2799595773

Other now opt-in features possibly affected too.
