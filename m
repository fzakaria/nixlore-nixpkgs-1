From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hoogle: add extraOptions
Date: Thu, 07 Mar 2024 06:05:21 +0000
Message-ID: <293950.r1921512390@nixpkgs.nixlore.dev>
In-Reply-To: <293950@nixpkgs.nixlore.dev>
References: <293950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293950#pullrequestreview-1921512390
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Would lib.strings.escapeShellArgs be better instead of concatStringsSep? Just in case unexpected strings are passed.

This is just an optional suggestion, diff lgtm.

Reviewed-by: katrinafyi <katrinafyi@users.noreply.github.com>
