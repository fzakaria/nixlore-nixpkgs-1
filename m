From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Thu, 27 Jun 2024 13:41:06 +0000
Message-ID: <316431.c2194721941@nixpkgs.nixlore.dev>
In-Reply-To: <316431@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#issuecomment-2194721941
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've though about the download speed a bit more and I think it's fine as it is for now.

If someone has an issue with long download times when rebuilding, we can ask them to just manually download the tar.gz file and do `(tigerjython.overrideAttrs { src = ./TigerJython.tar.gz; })`
