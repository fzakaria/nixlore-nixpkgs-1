From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlMinimal: 8.13.0 -> 8.14.0
Date: Thu, 29 May 2025 19:37:05 +0000
Message-ID: <411836.c2920391486@nixpkgs.nixlore.dev>
In-Reply-To: <411836@nixpkgs.nixlore.dev>
References: <411836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411836#issuecomment-2920391486
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`curl.tests.withCheck` was failing because it needs openssl to generate certificates.
