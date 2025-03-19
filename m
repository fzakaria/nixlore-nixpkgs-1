From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 19 Mar 2025 16:05:46 +0000
Message-ID: <385366.c2737215847@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2737215847
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandbox relaxed works here (for nushell as well as [espanso](https://github.com/NixOS/nixpkgs/pull/388183#issuecomment-2708431222)) but will be nice to go back to the full sandbox.

Recognizing that darwin isn't tier 1, it's still kind of a bummer to break so many builds for sandboxed darwin users -- was this recognized as an issue before merging? I should probably know this, but are hydra darwin builds done with sandbox enabled?

(I am grateful for the work done and recognize that many folks don't have access to darwin machines for testing.)
