From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx: wrap like sway
Date: Sun, 26 Nov 2023 11:09:08 +0000
Message-ID: <270013.c1826754055@nixpkgs.nixlore.dev>
In-Reply-To: <270013@nixpkgs.nixlore.dev>
References: <270013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270013#issuecomment-1826754055
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> broke my system

Ofc, this would break the ability to override sway. We have to use `lib.makeOverridable` to do it properly.

@kira-bruneau could you revert this?
