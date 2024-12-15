From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: fixup tpm support
Date: Sun, 15 Dec 2024 18:28:47 +0000
Message-ID: <363705.c2543991712@nixpkgs.nixlore.dev>
In-Reply-To: <363705@nixpkgs.nixlore.dev>
References: <363705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363705#issuecomment-2543991712
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is actually used for provisioning an Endorsement Key with swtpm. I don’t use it myself, I have another provisioning procedure. But I see it used on macOS for testing/ci purposes.
