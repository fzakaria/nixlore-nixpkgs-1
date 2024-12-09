From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{jaeger-client,opentracing}: drop
Date: Mon, 09 Dec 2024 17:46:36 +0000
Message-ID: <363656.c2528883571@nixpkgs.nixlore.dev>
In-Reply-To: <363656@nixpkgs.nixlore.dev>
References: <363656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363656#issuecomment-2528883571
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jaegertracing` should also be dropped. It is deprecated upstream, also in favor of OpenTelemetry.
