From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: add timeout option for devices
Date: Fri, 29 Nov 2024 01:41:12 +0000
Message-ID: <359882.c2506928625@nixpkgs.nixlore.dev>
In-Reply-To: <359882@nixpkgs.nixlore.dev>
References: <359882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359882#issuecomment-2506928625
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why a timeout of 1s on the reads? Wouldn't something like `read -t ${device.timeout} | timeout` work just the same? Or using `timeout`?
