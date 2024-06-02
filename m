From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Sun, 02 Jun 2024 01:08:26 +0000
Message-ID: <316431.c2143653758@nixpkgs.nixlore.dev>
In-Reply-To: <316431@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#issuecomment-2143653758
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure here was a hash mismatch. Probably the solution here is to update the hash in the source for TigerJython.tar and for the tjlogo64.png files.
