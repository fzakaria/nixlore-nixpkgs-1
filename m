From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yek: 0.16.0 -> 0.21.0
Date: Mon, 24 Feb 2025 07:47:36 +0000
Message-ID: <380294.c2677646891@nixpkgs.nixlore.dev>
In-Reply-To: <380294@nixpkgs.nixlore.dev>
References: <380294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380294#issuecomment-2677646891
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just rechecked, skipped tests are still failing on my machine except `lib_tests::test_serialize_repo_sort_order` that now passes, I removed the skip
