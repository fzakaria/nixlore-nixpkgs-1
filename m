From: "felixdorn" <felixdorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package-version-server: init at 0.0.7
Date: Thu, 09 Jan 2025 16:12:39 +0000
Message-ID: <353527.c2580688656@nixpkgs.nixlore.dev>
In-Reply-To: <353527@nixpkgs.nixlore.dev>
References: <353527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353527#issuecomment-2580688656
X-GitHub-Login: felixdorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Ofborg override the doCheck attribute somehow? The error is related to the tests failing, but they are disabled in the derivation, because they fail upstream.
