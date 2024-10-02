From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSearch: opensearch-plugin: opensearch-cli: No such file or directory
Date: Wed, 02 Oct 2024 18:25:40 +0000
Message-ID: <319323.c2389411502@nixpkgs.nixlore.dev>
In-Reply-To: <319323@nixpkgs.nixlore.dev>
References: <319323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319323#issuecomment-2389411502
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm noticing this as well when running `opensearch` rather than `opensearch-plugin`. The problem arises from within `opensearch-keystore`, which attempts to find `opensearch-cli` in the same directory `opensearch-keystore` was invoked from.
