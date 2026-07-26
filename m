From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Sun, 26 Jul 2026 09:01:57 +0000
Message-ID: <356387.c5082821103@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-5082821103
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages depend on `pcre-cpp` which is defined as a override of `pcre`, with `variant=cpp`:
- [ ] kodi @NixOS/kodi 
- [ ] eiskaltdcpp _unmaintained_
