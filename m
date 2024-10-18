From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 11.2.2 -> 11.2.2+security-01, fix CVE-2024-9264
Date: Fri, 18 Oct 2024 12:22:09 +0000
Message-ID: <349364.c2422350666@nixpkgs.nixlore.dev>
In-Reply-To: <349364@nixpkgs.nixlore.dev>
References: <349364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349364#issuecomment-2422350666
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't look like nixos is shipping duckdb by default with grafana either so by default we should be good ... at least i think so 🙈

Not by default, but there are numerous installations out there and you certainly can add `duckdb` to the service's PATH.

> (so stable with 10.4 is not affected)

Yeah, took a look at the patch this morning and it seems as if the component didn't exist in 10.4.
