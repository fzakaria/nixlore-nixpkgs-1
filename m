From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.databricks-sdk: 0.34.0 -> 0.35.0
Date: Thu, 24 Oct 2024 13:26:52 +0000
Message-ID: <349295.c2435297175@nixpkgs.nixlore.dev>
In-Reply-To: <349295@nixpkgs.nixlore.dev>
References: <349295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349295#issuecomment-2435297175
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures are caused by broken `opentelemetry-proto` and `dbx`. Hence, they are not regressions.
