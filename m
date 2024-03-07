From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dotnetCorePackages.dotnet_8.vmr.x86_64-darwin
Date: Thu, 07 Mar 2024 16:29:01 +0000
Message-ID: <294088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294088
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is timing out:

https://hydra.nixos.org/build/252338583

@veprbl apologies for the ping, but in #158395 you added darwin specific timeouts to another packages, and I'm curious how you arrived at the timeout values.  Is there a way to test it without first merging a conservative value and then later reducing it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294088
