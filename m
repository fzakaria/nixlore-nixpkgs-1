From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: portals.conf(5) not installed
Date: Fri, 24 Nov 2023 20:43:20 +0000
Message-ID: <269577.c1826073473@nixpkgs.nixlore.dev>
In-Reply-To: <269577@nixpkgs.nixlore.dev>
References: <269577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269577#issuecomment-1826073473
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the issue is that the file is not installed (linked), we currently only link subset of files. https://github.com/NixOS/nixpkgs/pull/268197 might fix that.
