From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 7.0.2 -> 7.1.0
Date: Wed, 10 Apr 2024 15:02:24 +0000
Message-ID: <295615.c2047799555@nixpkgs.nixlore.dev>
In-Reply-To: <295615@nixpkgs.nixlore.dev>
References: <295615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295615#issuecomment-2047799555
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we merge this? There was a critical level CVE in rust https://blog.rust-lang.org/2024/04/09/cve-2024-24576.html and the `rules_rust` version that fixes it contains changes which require the `reproducible` feature from `7.1.0`: https://github.com/bazelbuild/rules_rust/pull/2453. I'm worried that the updated `rules_rust` work with the current Bazel `7.0.2`.
