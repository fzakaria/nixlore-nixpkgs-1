From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: unpin protobuf
Date: Sun, 30 Jun 2024 06:41:43 +0000
Message-ID: <322756.c2198454141@nixpkgs.nixlore.dev>
In-Reply-To: <322756@nixpkgs.nixlore.dev>
References: <322756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322756#issuecomment-2198454141
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the CI logs again, it was the server (`murmur`) which still failed to build, since I only added the new cmake flag to the client expression.
