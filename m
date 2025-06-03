From: "machine424" <machine424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 3.1.0 -> 3.4.1
Date: Tue, 03 Jun 2025 19:10:59 +0000
Message-ID: <412782.c2936792165@nixpkgs.nixlore.dev>
In-Reply-To: <412782@nixpkgs.nixlore.dev>
References: <412782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412782#issuecomment-2936792165
X-GitHub-Login: machine424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't hesitate to reach out on slack https://cloud-native.slack.com/archives/C167KFM6C for such questions.
That's debug/hidden param to speed up compaction is what the test is using here https://github.com/prometheus/prometheus/blob/40a27ce87591487239d07e5f47010f114ee5bea2/cmd/prometheus/main_test.go#L844

The test is intentionally high-level to better emulate and prevent regressions related to that bug, while also exercising the 'compact during scraping' scenario. Additional tests are continuously added to cover more scenarios. If you have suggestions, please reach out, it's always better to catch issues upstream. Having safeguards on your side is useful as well.
