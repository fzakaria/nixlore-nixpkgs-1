From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: 8.0.1 -> 8.0.2
Date: Fri, 17 Jan 2025 17:49:49 +0000
Message-ID: <374481.c2598886156@nixpkgs.nixlore.dev>
In-Reply-To: <374481@nixpkgs.nixlore.dev>
References: <374481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374481#issuecomment-2598886156
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a question: Do I have to run those tests (the ones which fail) separately, or do they run automatically?

if you build the package, they run as part of the build process

> Also did you ever use this software before? Asking for the reason if it is possible the previous version could have left behind some state. (Personally I have never installed it before))

> I don't know if it is possible that the unit test includes opening a port on your network and your firewall does not allow that, and that being the reason for the timeout.

it does all of that in the build sandbox, so that should not be a problem
