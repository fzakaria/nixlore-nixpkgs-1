From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: support aarch64-{darwin,linux}, x86_64-darwin
Date: Sun, 02 Mar 2025 19:45:26 +0000
Message-ID: <371232.r2652801716@nixpkgs.nixlore.dev>
In-Reply-To: <371232@nixpkgs.nixlore.dev>
References: <371232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371232#pullrequestreview-2652801716
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok, `diffoscope` does not evaluate on `aarch64-linux` either for the same reason.
This PR is a net benefit as `frida` is currently not supported on those platforms.

Thanks @cherryman!

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
