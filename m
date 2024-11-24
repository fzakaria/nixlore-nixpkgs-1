From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 24 Nov 2024 03:04:39 +0000
Message-ID: <355847.c2495772722@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2495772722
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Identifying package rebuilds and adding appropriate labels to the repository.
> (Optional) Rebuilding selected packages for Linux/macOS.

I wonder if we can reuse some of your (@Mic92's) previous work and make calls out to `nixpkgs-review`? At the least, it could be a partial stopgap if we can't meet the deadline.
