From: "jacobfoard" <jacobfoard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bazel_6: 6.3.2 -> 6.4.0
Date: Thu, 26 Oct 2023 17:28:52 +0000
Message-ID: <262238.c1781542658@nixpkgs.nixlore.dev>
In-Reply-To: <262238@nixpkgs.nixlore.dev>
References: <262238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262238#issuecomment-1781542658
X-GitHub-Login: jacobfoard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to have helped enough to get the sha for envoy `sha256-AMvAo3PhtvNp5p4XmncRJ5LJm8gu9xXWfWoIrm0qn1A=`.
Unfortunately (or maybe fortunately? 😅), I got the same `com_github_lyft_protoc_gen_star` errors as the [x86 ofborg build](https://logs.ofborg.org/?key=nixos/nixpkgs.262238&attempt_id=ba057cc9-5dc0-43f2-8814-08b7b5d7309b).
