From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable failing network tests
Date: Sun, 22 Sep 2024 08:35:04 +0000
Message-ID: <343541.c2366073531@nixpkgs.nixlore.dev>
In-Reply-To: <343541@nixpkgs.nixlore.dev>
References: <343541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343541#issuecomment-2366073531
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures for the TLS tests are not network related but OpenSSL related. There are patches for those on the Node.js repo, I'll send a PR to include those patches instead.
