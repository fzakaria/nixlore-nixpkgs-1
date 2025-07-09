From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sentence-transformers: disable load-sensitive test
Date: Wed, 09 Jul 2025 19:33:53 +0000
Message-ID: <423873.patch.227b0230420c@nixpkgs.nixlore.dev>
In-Reply-To: <423873@nixpkgs.nixlore.dev>
References: <423873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423873/commits/227b0230420c8e8555838a48e8215f39cef77bbf
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_performance_with_large_vectors` fails under load.
