From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More zipAttrsWith
Date: Wed, 27 Mar 2024 14:25:53 +0000
Message-ID: <299345.c2022905850@nixpkgs.nixlore.dev>
In-Reply-To: <299345@nixpkgs.nixlore.dev>
References: <299345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299345#issuecomment-2022905850
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`concatMap` is basically unused.
`filterAttrs` isn't, but no gain, although the "-26%" cpu time stat is hilariously wrong https://github.com/NixOS/nixpkgs/pull/299345/checks?check_run_id=23133251530.
