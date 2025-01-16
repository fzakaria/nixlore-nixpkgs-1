From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.10.2 -> 4.10.3
Date: Thu, 16 Jan 2025 14:24:43 +0000
Message-ID: <371819.r2556303570@nixpkgs.nixlore.dev>
In-Reply-To: <371819@nixpkgs.nixlore.dev>
References: <371819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371819#pullrequestreview-2556303570
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please fix this in a follow-up PR and make sure to backport both this PR here and the follow-up PR.

`electron_31` will be marked as insecure/EOL on `release-24.11` as well not just `unstable`.

If you don't want to backport, that's fine as well and up to you to decide.
Just note that users will be presented with the error outlined in #370758 and then have to explicitly opt-into the EOL `electron_31`.
