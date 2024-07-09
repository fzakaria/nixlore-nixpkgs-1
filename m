From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] opentelemetry-collector: apply patch for CVE-2024-36129
Date: Tue, 09 Jul 2024 17:06:37 +0000
Message-ID: <325082.c2218247860@nixpkgs.nixlore.dev>
In-Reply-To: <325082@nixpkgs.nixlore.dev>
References: <325082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325082#issuecomment-2218247860
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this need applying to the -contrib copy too?

Hum good catch. Do you see a way to that in a reasonable way? The dep is pulled via `go mod` https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/c0b51136575aa7ba89326d18edb4549e7e1bbdb9/cmd/otelcontribcol/go.mod#L208
