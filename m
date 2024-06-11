From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cross compilation onnxruntime
Date: Tue, 11 Jun 2024 22:43:31 +0000
Message-ID: <306042.c2161720594@nixpkgs.nixlore.dev>
In-Reply-To: <306042@nixpkgs.nixlore.dev>
References: <306042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306042#issuecomment-2161720594
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was banned for 6 weeks, unable to respond.

This is a bit tricky, as python packages have two feet: one in the depsBuildHost and the other in the depsHostHost world. Not sure how python packages should look when both compiling against them and using them for c-style linking
