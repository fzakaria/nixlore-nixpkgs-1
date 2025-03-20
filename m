From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Thu, 20 Mar 2025 20:59:39 +0000
Message-ID: <387173.c2741647927@nixpkgs.nixlore.dev>
In-Reply-To: <387173@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#issuecomment-2741647927
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another comment: at the moment environment variables are set as a list of strings. Could it done as an attr-set? For example, modifying or appending to the `PATH` variable in [my above example](https://github.com/NixOS/nixpkgs/pull/387173#issuecomment-2741436282) is somewhat painful because the `"VAR=value"` string would have to be parsed into a key-value pairs before modification and recombination. Though I don't know if this is beyond the scope of this current PR.
