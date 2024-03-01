From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] ungoogled-chromium: 122.0.6261.69-1 -> 122.0.6261.94-1
Date: Fri, 01 Mar 2024 00:00:11 +0000
Message-ID: <292380.c1972173749@nixpkgs.nixlore.dev>
In-Reply-To: <292380@nixpkgs.nixlore.dev>
References: <292380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292380#issuecomment-1972173749
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 292380` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox

---

~~~bash
# git describe --abbrev=40
23.11-3917-g068d4db604958d05d0b46c47f79b507d84dbc069
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/9q4zy195i4glr21lv4arnjkma0znrcdl-vm-test-run-chromium-ungoogled
~~~
