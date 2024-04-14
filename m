From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua.tests.checkSetupHook: test lua setup hook for http package
Date: Sun, 14 Apr 2024 05:14:20 +0000
Message-ID: <300905.c2053908262@nixpkgs.nixlore.dev>
In-Reply-To: <300905@nixpkgs.nixlore.dev>
References: <300905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300905#issuecomment-2053908262
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lua*.tests.checkSetupHook` got broken very fast again &ndash; it doesn't work on current `staging-next` branch already, and consequently `knot-resolver` also fails again.
