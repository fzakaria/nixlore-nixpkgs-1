From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: 1.19.3 -> 1.19.4, vault-bin: 1.19.3 -> 1.19.4
Date: Thu, 22 May 2025 21:38:22 +0000
Message-ID: <407729.c2902631793@nixpkgs.nixlore.dev>
In-Reply-To: <407729@nixpkgs.nixlore.dev>
References: <407729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407729#issuecomment-2902631793
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-4166 https://discuss.hashicorp.com/t/hcsec-2025-09-vault-may-expose-sensitive-information-in-error-logs-when-processing-malformed-data-with-the-kv-v2-plugin/74717
