From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mautrix: declares dep on olm as optional but depends unconditionally
Date: Tue, 20 Aug 2024 15:00:56 +0000
Message-ID: <336052.c2299078834@nixpkgs.nixlore.dev>
In-Reply-To: <336052@nixpkgs.nixlore.dev>
References: <336052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336052#issuecomment-2299078834
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could disable the tests that use libolm so that downstream packages that don’t already pull in `optional-dependencies.encryption` don’t trigger the warning. That won’t remove encryption support from any package that already has it.
