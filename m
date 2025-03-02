From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installShellFiles: add support for additional shells in `installShellCompletion`
Date: Sun, 02 Mar 2025 15:28:23 +0000
Message-ID: <384084.c2692782212@nixpkgs.nixlore.dev>
In-Reply-To: <384084@nixpkgs.nixlore.dev>
References: <384084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384084#issuecomment-2692782212
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xonsh intends to make use of bash completions out of the box (not on NixOS tho, to be fixed by https://github.com/NixOS/nixpkgs/pull/386311). It also supports completions written in Python[[1]](https://xon.sh/tutorial_completers.html), but I'm not sure if they can be vendored and used automatically. Asked upstream in https://github.com/xonsh/xonsh/discussions/5805 and waiting for reply :)

Update: found it documented
  - https://xon.sh/envvars.html#xonsh-completer-dirs
