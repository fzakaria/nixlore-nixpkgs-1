From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devhub: init at 0.120.0
Date: Mon, 08 Jul 2024 15:08:18 +0000
Message-ID: <324499.c2214391573@nixpkgs.nixlore.dev>
In-Reply-To: <324499@nixpkgs.nixlore.dev>
References: <324499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324499#issuecomment-2214391573
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having some trouble getting this to work on NixOS, but I don't have a good way to verify that it's not just my system being borked.

```
[nix-shell:~/.cache/nixpkgs-review/pr-324499]$ results/devhub/bin/devhub --help
Checking for update
Update for version 0.102.0 is not available (latest version: 0.102.0, downgrade is disallowed).
[871549:0708/170213.885567:FATAL:gpu_data_manager_impl_private.cc(445)] GPU process isn't usable. Goodbye.
```

Could someone check whether the application works for them?
