From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin.stdenv: use CoreFoundation instead of CF
Date: Fri, 03 Nov 2023 14:07:47 +0000
Message-ID: <265102.c1792502685@nixpkgs.nixlore.dev>
In-Reply-To: <265102@nixpkgs.nixlore.dev>
References: <265102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265102#issuecomment-1792502685
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT we have 3k regressions on Darwin which can't really be fixed without this, so we basically have to eat the rebuild count.
