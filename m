From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Tue, 26 Nov 2024 14:21:32 +0000
Message-ID: <354451.c2500931752@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2500931752
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example in https://github.com/NixOS/nixpkgs/pull/49856 both (`removeReferencesTo` and `disallowedReferences`) were added to reduce closure size. If I understand you correctly, we should just have one or the other?
If so: There is no mention of `disallowedReferences` in the `nixpkgs` manual. We should add a best practice to it (Well..What is the best practice here?)
