From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: `testVersion` -> `versionCheckHook` where applicable
Date: Tue, 16 Jul 2024 06:01:50 +0000
Message-ID: <327517.c2230089039@nixpkgs.nixlore.dev>
In-Reply-To: <327517@nixpkgs.nixlore.dev>
References: <327517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327517#issuecomment-2230089039
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  the independent env is relevant

The hook does [run](https://github.com/NixOS/nixpkgs/blob/45eb64faac1a6fb88d5304bd8f7e8d9e9a4dd442/pkgs/by-name/ve/versionCheckHook/hook.sh#L3) in a clean environment with a different working directory -- which was actually added for similar reasons [here](https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1641912280). Once again though, this feels more like you taking issue with the existence and efficacy of the hook itself rather than this PR specifically. I would highly encourage opening a separate issue to discuss this
