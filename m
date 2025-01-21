From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-client: fix bounds
Date: Tue, 21 Jan 2025 23:24:59 +0000
Message-ID: <375138.c2605944892@nixpkgs.nixlore.dev>
In-Reply-To: <375138@nixpkgs.nixlore.dev>
References: <375138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375138#issuecomment-2605944892
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried the `appendPatch` helper? Looks a bit cleaner and there should be plenty of examples in the same file.
