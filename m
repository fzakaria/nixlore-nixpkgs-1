From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: support structuredAttrs in setup hooks
Date: Tue, 10 Sep 2024 14:31:28 +0000
Message-ID: <340862.r2292719504@nixpkgs.nixlore.dev>
In-Reply-To: <340862@nixpkgs.nixlore.dev>
References: <340862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340862#pullrequestreview-2292719504
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you so much 🥲 When doing https://github.com/NixOS/nixpkgs/pull/339702, before I fixed the SSH signing tests, I had a terribly hard time trying to figure out how to get it to pass `cargo nextest run --filterset "not 'test(#test_ssh_signing::*)'"` and eventually gave up and changed the syntax to `!test(test_ssh_signing::)`.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
