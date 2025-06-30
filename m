From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: set SSL_CERT_FILE based on finalAttrs
Date: Mon, 30 Jun 2025 14:33:26 +0000
Message-ID: <420978.c3019406397@nixpkgs.nixlore.dev>
In-Reply-To: <420978@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978#issuecomment-3019406397
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear if we even want to fix it like this. This PR increases eval cpuTime by 2%, which might be too significant.
