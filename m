From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impl: 1.3.0 -> 1.4.0
Date: Mon, 13 Jan 2025 11:29:15 +0000
Message-ID: <373136.c2586854332@nixpkgs.nixlore.dev>
In-Reply-To: <373136@nixpkgs.nixlore.dev>
References: <373136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373136#issuecomment-2586854332
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao thanks for merging this 🙌

Would it be an option to backport this package update to stable? As of 1.3.0, `impl` does not even support [Go modules](https://go.dev/ref/mod), a feature that has been enabled by default in Go 1.16, which was released almost 4 years ago.
