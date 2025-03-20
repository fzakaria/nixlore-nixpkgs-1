From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimports from gotools seems to depend on go at runtime in some cases.
Date: Thu, 20 Mar 2025 08:57:18 +0000
Message-ID: <390770.r2701758664@nixpkgs.nixlore.dev>
In-Reply-To: <390770@nixpkgs.nixlore.dev>
References: <390770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390770#pullrequestreview-2701758664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

goimports shouldn't care to much about the version but most other tools do and sometimes the diagnostics are even based on the available go.
