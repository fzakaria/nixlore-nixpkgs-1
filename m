From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oci-containers: consolidate capabilities interface
Date: Mon, 09 Dec 2024 23:45:40 +0000
Message-ID: <363574.r2490379728@nixpkgs.nixlore.dev>
In-Reply-To: <363574@nixpkgs.nixlore.dev>
References: <363574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363574#pullrequestreview-2490379728
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This matches what I had in mind in our [discussion](https://github.com/NixOS/nixpkgs/pull/349537#pullrequestreview-2486922190).
The behavior seems to be well covered by the tests, the documentation is clear, and it now supports overriding.
It also matches what Arion does (a docker compose wrapper), which is nice, and also means that it's a proven solution.

Reviewed-by: roberth <roberth@users.noreply.github.com>
