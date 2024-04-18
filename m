From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] kubernetes: 1.28.7 -> 1.28.9
Date: Thu, 18 Apr 2024 20:21:16 +0000
Message-ID: <304897.r2009812685@nixpkgs.nixlore.dev>
In-Reply-To: <304897@nixpkgs.nixlore.dev>
References: <304897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304897#pullrequestreview-2009812685
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

CVE-2024-3177 seems to be only fixed in 1.28.9 according to the [changelog](https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/CHANGELOG-1.28.md#important-security-information), so please use this version.
