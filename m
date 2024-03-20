From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fido2luks: move to by-name & fix build
Date: Wed, 20 Mar 2024 03:24:55 +0000
Message-ID: <297238.c2008607020@nixpkgs.nixlore.dev>
In-Reply-To: <297238@nixpkgs.nixlore.dev>
References: <297238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297238#issuecomment-2008607020
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get my Nitrokey 3C NFC to work with fido2luks, so maybe I should remove the fix for nitrokeys. On the other hand, fido2luks is at least able to detect fido2 tokens using the nitrokey firmware, which is a slight improvement.
