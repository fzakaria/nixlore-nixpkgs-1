From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] srcOnly: Some improvements
Date: Tue, 08 Oct 2024 17:09:42 +0000
Message-ID: <345198.c2400405198@nixpkgs.nixlore.dev>
In-Reply-To: <345198@nixpkgs.nixlore.dev>
References: <345198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345198#issuecomment-2400405198
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like outputs = [ "out" ]; was just lost. Probably because bin output is now still declared and expects some output.

Yup, clearly forgot to re-include that when rewriting. I'll submit a fix now. Have any derivations I can include as nixos tests?
