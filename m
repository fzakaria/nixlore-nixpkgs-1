From: "halfbyte-bevuta" <halfbyte-bevuta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: support bundler 2.6 checksums / make gemset.nix obsolete
Date: Tue, 01 Sep 2026 11:39:26 +0000
Message-ID: <372597.c5493357464@nixpkgs.nixlore.dev>
In-Reply-To: <372597@nixpkgs.nixlore.dev>
References: <372597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372597#issuecomment-5493357464
X-GitHub-Login: halfbyte-bevuta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has been lying around for a while. I'm currently in the process of securing backing of the company I freelance for to fix this issue by modifying bundlerEnv to be able to read checksums from Gemfile.lock if they exist and skip the `gemset.nix` altogether, so that we can slowly get rid of bundix.

Question for everyone watching this: Is anyone already working on something similar so that we could team up? We don't want to NIH this, but from the conversation in this issue, it is very unclear to me if there's any ongoing effort or if everyone is just waiting for someone else to make the first move.
