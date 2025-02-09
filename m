From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: try more OCR options
Date: Sun, 09 Feb 2025 13:32:57 +0000
Message-ID: <375504.c2646305529@nixpkgs.nixlore.dev>
In-Reply-To: <375504@nixpkgs.nixlore.dev>
References: <375504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375504#issuecomment-2646305529
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 The test does not seem to be flaky, i.e. I haven't been able to get a “bad revision” to fail, yet. However, `--check` reveals that the test already fails with good revisions, so the rebuild caused by this PR just revealed an already existing problem.
