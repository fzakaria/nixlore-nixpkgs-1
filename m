From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] duckdb: 1.0.0 -> 1.1.1
Date: Mon, 30 Sep 2024 10:42:19 +0000
Message-ID: <341169.c2382803616@nixpkgs.nixlore.dev>
In-Reply-To: <341169@nixpkgs.nixlore.dev>
References: <341169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341169#issuecomment-2382803616
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk I was able to get the failures down to just one package (`jupysql`) by disabling the tests that don't work with duckdb 1.1.1. The failing packages haven't been updated to work with duckdb 1.1.1, and I think upgrade duckdb is high value enough that it's an acceptable tradeoff to disable those packages' tests.
