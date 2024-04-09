From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxManualConfig: Use a pure-Nix readConfig
Date: Tue, 09 Apr 2024 16:30:54 +0000
Message-ID: <302802.c2045614968@nixpkgs.nixlore.dev>
In-Reply-To: <302802@nixpkgs.nixlore.dev>
References: <302802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302802#issuecomment-2045614968
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just commenting that one of the uncertainties I had about my changes is whether or not it handled all varieties of string quoting (if multiple are even supported) in all circumstances, etc. It hasn't been tested or examined very thoroughly.

It does look like in the normal case extraConfig in patches is handled by the generic configuration stuff. I had to add it separately because my stuff doesn't use that (though it should in the future).

It's unclear if the config passed by the generic builder is even right?

I think this PR is okay, it's just not as much as I'd like. It's a step in the right direction though. I need to double check that it works properly with my stuff in that repo.
