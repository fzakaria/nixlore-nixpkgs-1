From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb: 0.5.7 -> 0.5.11
Date: Tue, 01 Oct 2024 19:50:29 +0000
Message-ID: <345372.c2386914953@nixpkgs.nixlore.dev>
In-Reply-To: <345372@nixpkgs.nixlore.dev>
References: <345372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345372#issuecomment-2386914953
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll push out the needed langchain updates this afternoon.

You also have a flaky test at chromadb/test/proto/test_utils.py::test_retry_interceptor
