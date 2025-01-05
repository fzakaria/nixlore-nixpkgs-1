From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: update default to OTP 27
Date: Sun, 05 Jan 2025 13:32:54 +0000
Message-ID: <368120.c2571628392@nixpkgs.nixlore.dev>
In-Reply-To: <368120@nixpkgs.nixlore.dev>
References: <368120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368120#issuecomment-2571628392
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`beamPackages` should also be overridden if `erlang` is overridden, or there will be ABI mismatches
