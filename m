From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitlab-runner: extraPackages has no effect as shell executor
Date: Mon, 20 Oct 2025 15:16:47 +0000
Message-ID: <420039.c3422538412@nixpkgs.nixlore.dev>
In-Reply-To: <420039@nixpkgs.nixlore.dev>
References: <420039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420039#issuecomment-3422538412
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if I understand correctly, to solve this issue you must declare the packeges in `environment.systemPackages`?
