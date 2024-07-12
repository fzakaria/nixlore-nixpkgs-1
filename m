From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Fri, 12 Jul 2024 11:44:37 +0000
Message-ID: <301634.c2225411949@nixpkgs.nixlore.dev>
In-Reply-To: <301634@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#issuecomment-2225411949
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this LGTM, except that I'd really like this to be split into a `stdenv` and a `vala` commit. Makes it a lot easier to find it when someone may start bisecting.
