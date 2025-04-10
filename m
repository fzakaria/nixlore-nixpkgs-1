From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Thu, 10 Apr 2025 13:51:04 +0000
Message-ID: <397658.c2793258151@nixpkgs.nixlore.dev>
In-Reply-To: <397658@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#issuecomment-2793258151
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure was due to remoting feature and fetching the wrong sundial archive; checksum now copied from upstream.

Current `pyproject.toml` patch currently breaks Darwin builds; we need to conditionally patch it, lest we remove wheel-embedded binaries in favor of substituted store paths.
