From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spatialite_tools
Date: Tue, 06 Aug 2024 13:21:51 +0000
Message-ID: <332723.c2271282909@nixpkgs.nixlore.dev>
In-Reply-To: <332723@nixpkgs.nixlore.dev>
References: <332723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332723#issuecomment-2271282909
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `libz` to the buildInputs fixes the issue, I'll create a PR…
