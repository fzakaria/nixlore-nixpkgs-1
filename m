From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: add passwordFile to structured SAE entries
Date: Sat, 04 Jan 2025 08:53:01 +0000
Message-ID: <365727.c2570823991@nixpkgs.nixlore.dev>
In-Reply-To: <365727@nixpkgs.nixlore.dev>
References: <365727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365727#issuecomment-2570823991
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it still make sense to have `saePasswordsFile` now? I think having `saePasswords`, `saePasswordsFiles` and `saePasswords.*.passwordFile` is a bit confusing.
