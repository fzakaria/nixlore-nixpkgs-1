From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: use CMake 3.9.2 when building clr
Date: Tue, 23 Apr 2024 21:03:21 +0000
Message-ID: <306375.r2018296947@nixpkgs.nixlore.dev>
In-Reply-To: <306375@nixpkgs.nixlore.dev>
References: <306375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306375#pullrequestreview-2018296947
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have reviewed the code and it looks good to me.
The version hashes match the ones from the update to 3.9.2 at https://github.com/NixOS/nixpkgs/pull/304111, and I have tested that the downloads for the updated source work.

I'm a bit surprised it was really only necessary to change the CMake version used by `clr` and not anywhere else, but your testing seems to confirm that.

That's enough for me to approve this change.

I am currently still running `nixpkgs-review`, to check if this change fixes all of the broken packages, and confirm what you saw in your testing.

Since the build is broken on master anyways, if anyone decides they want to just merge this and not wait for `nixpkgs-review` to finish, go ahead.

Reviewed-by: mschwaig <mschwaig@users.noreply.github.com>
