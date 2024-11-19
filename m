From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "opentelemetry-collector-contrib: 0.110.0 -> 0.112.0"
Date: Tue, 19 Nov 2024 17:18:19 +0000
Message-ID: <357322.c2486304306@nixpkgs.nixlore.dev>
In-Reply-To: <357322@nixpkgs.nixlore.dev>
References: <357322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357322#issuecomment-2486304306
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/open-telemetry/opentelemetry-collector-contrib/tree/v0.110.0/cmd/otelcontribcol lost its main.go in the next release.

> This folder contains the sources for the otelcontribcol test binary. This binary is intended for internal **TEST PURPOSES ONLY**. The source files in this folder are **NOT** the ones used to build any official OpenTelemetry Collector releases.
