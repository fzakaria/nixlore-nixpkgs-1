From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeltachat: do not use __FILE__ as a path to headers location
Date: Tue, 21 Nov 2023 10:01:58 +0000
Message-ID: <268920.r1741577359@nixpkgs.nixlore.dev>
In-Reply-To: <268920@nixpkgs.nixlore.dev>
References: <268920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268920#pullrequestreview-1741577359
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why use `$out` once and `${placeholder "out"}` the other time?
EDIT: I guess the latter just avoids quoting issues.
