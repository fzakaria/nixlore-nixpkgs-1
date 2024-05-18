From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] mesa: default to Apple libGL on Darwin
Date: Sat, 18 May 2024 11:41:42 +0000
Message-ID: <290421.c2118794192@nixpkgs.nixlore.dev>
In-Reply-To: <290421@nixpkgs.nixlore.dev>
References: <290421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290421#issuecomment-2118794192
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, update on this: whatever happened in Qt in the meantime fixed the lrelease crashes, so we should be _largely_ unblocked here. I'm running nixpkgs-review on the community builder and will post results here, but right now I'm looking at ~100-200 projected total failures, and most of them seem unrelated to this change.
