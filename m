From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeltachat: do not use __FILE__ as a path to headers location
Date: Tue, 21 Nov 2023 10:14:23 +0000
Message-ID: <268920.c1820616246@nixpkgs.nixlore.dev>
In-Reply-To: <268920@nixpkgs.nixlore.dev>
References: <268920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268920#issuecomment-1820616246
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why use `$out` once and `${placeholder "out"}` the other time? EDIT: I guess the latter just avoids quoting issues.

Yeah, `placeholder` is slightly easier to put into `'"..."'`
