From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Wed, 18 Jun 2025 18:03:00 +0000
Message-ID: <417811.c2985237933@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2985237933
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running nixpkgs-review on Darwin:
       > FAILED chromadb/test/test_chroma.py::GetAPITest::test_local_db - ValueError: An instance of Chroma already exists for ephemeral with different settings

Please disable that test (preferably on Darwin alone)
