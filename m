From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jq: CVE-2024-53427 & CVE-2025-48060
Date: Thu, 29 May 2025 20:07:41 +0000
Message-ID: <411881.c2920459646@nixpkgs.nixlore.dev>
In-Reply-To: <411881@nixpkgs.nixlore.dev>
References: <411881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411881#issuecomment-2920459646
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, this does seem to be an issue...
The following commits would need to be backported:
[CVE-2025-48060](https://nvd.nist.gov/vuln/detail/CVE-2025-48060) (7.7): TBA (No official patch for this)
CVE-2024-53427 (8.1): https://github.com/jqlang/jq/commit/a09a4dfd55e6c24d04b35062ccfe4509748b1dd3
[CVE-2024-23337](https://nvd.nist.gov/vuln/detail/CVE-2024-23337) (4.1): https://github.com/jqlang/jq/commit/de21386681c0df0104a99d9d09db23a9b2a78b1e (Unsure about this one, doesn't seem to be that critical)
