From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: wrap binary with libsecret and gpg optionally
Date: Thu, 24 Apr 2025 21:37:24 +0000
Message-ID: <401420.c2828917142@nixpkgs.nixlore.dev>
In-Reply-To: <401420@nixpkgs.nixlore.dev>
References: <401420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401420#issuecomment-2828917142
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how I feel about doing this for libsecret and GPG, as they are optional dependencies.  That is, a user can use oama with only a D-Bus Secret Service, or only a GPG-encrypted file.  For hard dependencies, yes, absolutely pull them in and put them on `$PATH` with `makeWrapper`, so we should do this for `uname`, but I would rather not for `libsecret` and `gpg`.
