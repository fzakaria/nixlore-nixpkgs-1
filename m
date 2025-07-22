From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Tue, 22 Jul 2025 19:05:11 +0000
Message-ID: <409797.c3104440480@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3104440480
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar 
> I don't think we'll have operating systems or hardware devices described as packages. If we do, I think we can add this in the future.

The Linux kernel is an operating system so kernel CVEs use `o` in this field.
Example: https://nvd.nist.gov/vuln/detail/CVE-2024-1086
