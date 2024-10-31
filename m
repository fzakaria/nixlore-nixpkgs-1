From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building an oci container image with babashka results in > 600 megabyte image
Date: Thu, 31 Oct 2024 17:50:00 +0000
Message-ID: <352635.c2450479486@nixpkgs.nixlore.dev>
In-Reply-To: <352635@nixpkgs.nixlore.dev>
References: <352635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352635#issuecomment-2450479486
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The :deps entry is managed by deps.clj and requires a java installation to resolve and download dependencies.

The JDK. Babashka requires a java installation to resolve and download dependencies
