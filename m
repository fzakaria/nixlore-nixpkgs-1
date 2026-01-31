From: "tani" <tani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Sat, 31 Jan 2026 10:07:38 +0000
Message-ID: <346392.c3828078408@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-3828078408
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed at the beginning, acl2-full contains a lot of unnecessarily complex code intended for benchmarking, so this behavior is entirely expected.

In my opinion, we should have two discussions: first, about introducing a new official recommended recipe called acl2-basic (`make basic`, recommended by the upstream), and second, about deprecating the current acl2-full recipe due to the build errors. If you agree, let's open two separate issues to dive into these topics.
