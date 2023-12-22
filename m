From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: 23.3.1 -> 23.3.3
Date: Fri, 22 Dec 2023 00:27:49 +0000
Message-ID: <263271.c1867083433@nixpkgs.nixlore.dev>
In-Reply-To: <263271@nixpkgs.nixlore.dev>
References: <263271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263271#issuecomment-1867083433
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another note here is `23.4.daily-202312162035-4f60ff09~ubuntu22.04.1` also fixed some issue around `schema --config-file`. You might get some permission error or `cloudinit.sources.DataSourceNotFoundException: Did not find any data source, searched classes: (DataSourceNone)` during schema checks. These seems to be fine with daily version in the same environment.
