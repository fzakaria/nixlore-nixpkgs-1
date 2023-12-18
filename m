From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] setuptools-rust-hook: Use correct python for cross
Date: Mon, 18 Dec 2023 20:12:13 +0000
Message-ID: <262123.c1861520573@nixpkgs.nixlore.dev>
In-Reply-To: <262123@nixpkgs.nixlore.dev>
References: <262123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262123#issuecomment-1861520573
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kjeremy can you do the fix noticed in the comment before this one?

Do you mean rebase on https://github.com/NixOS/nixpkgs/pull/263082? If so then yes I can do that. Note that my solution to this isn't correct because I had `binfmt` enabled.
