From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor fails for duplicate versions of same crate
Date: Sun, 23 Mar 2025 23:20:51 +0000
Message-ID: <359340.c2746543097@nixpkgs.nixlore.dev>
In-Reply-To: <359340@nixpkgs.nixlore.dev>
References: <359340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359340#issuecomment-2746543097
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming building the tauri app would be better, but you aren't able to due to the duplication.

It's not better yet because the electron version is more stable. But I wanted to package the tauri version as a second option. I will try again on top of your PR.
