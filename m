From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: Build failure if package depends on package in git repo that uses workspace inheritance
Date: Sun, 29 Jun 2025 14:28:19 +0000
Message-ID: <406228.c3016750276@nixpkgs.nixlore.dev>
In-Reply-To: <406228@nixpkgs.nixlore.dev>
References: <406228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406228#issuecomment-3016750276
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have a quick fix already but I am dealing with quite the rebuild right now, because it would affect anything and everything that has a dependency on some cargo crate. However, if this works, I at least have done a bit of a smoke test to prove that this change doesn't break a lot.

https://github.com/user-attachments/assets/26151465-8f2f-4489-994b-b0e76f1e7cfe
