From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: add passwordFile to structured SAE entries
Date: Sat, 04 Jan 2025 12:12:35 +0000
Message-ID: <365727.c2571270384@nixpkgs.nixlore.dev>
In-Reply-To: <365727@nixpkgs.nixlore.dev>
References: <365727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365727#issuecomment-2571270384
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely a bit confusing, but I didn't want to introduce a breaking change by removing the `saePasswordsFile` option. There might still be merit to this option though, if you are trying to hide MAC addresses from a public repository.
