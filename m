From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Tue, 10 Feb 2026 08:01:01 +0000
Message-ID: <324614.r3777312288@nixpkgs.nixlore.dev>
In-Reply-To: <324614@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#pullrequestreview-3777312288
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@roberth the changes here LGTM, and I have been using these `{host,build}System` arguments for a while and I think this can help the confusion found [here](https://discourse.nixos.org/t/how-do-i-cross-compile-a-flake/12062/22).

Do you think the merge conflicts could be solved easily and we can merge this?

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
