From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Thu, 08 May 2025 00:56:08 +0000
Message-ID: <402555.r2823562876@nixpkgs.nixlore.dev>
In-Reply-To: <402555@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#pullrequestreview-2823562876
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The scripts are missing some runtime dependencies (e.g., wget) and also expect the `libexec/kraken2` directory to be in the path.
