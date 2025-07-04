From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Fri, 04 Jul 2025 07:08:19 +0000
Message-ID: <422311.c3034771594@nixpkgs.nixlore.dev>
In-Reply-To: <422311@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#issuecomment-3034771594
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  Could you please elaborate more on this:

> why stdenvNoCC? the scripts use cc under the hood, so they need to be wrapped (with makeWrapper) or patched (with patsh)

Should I just use `stdenv` instead?
