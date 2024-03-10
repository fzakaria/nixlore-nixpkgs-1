From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 11.8.0 -> 11.9.0
Date: Sun, 10 Mar 2024 00:49:46 +0000
Message-ID: <291263.c1987027232@nixpkgs.nixlore.dev>
In-Reply-To: <291263@nixpkgs.nixlore.dev>
References: <291263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291263#issuecomment-1987027232
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses CVE-2024-24246 (though the CVE description is incorrect - 11.9.0 _does_ fix the issue assuming the issue is addressed by https://github.com/qpdf/qpdf/commit/cb0f390cc1f98a8e82b27259f8f3cd5f162992eb)
