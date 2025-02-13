From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykickstart: init at 3.62
Date: Thu, 13 Feb 2025 09:54:17 +0000
Message-ID: <381653.r2614448745@nixpkgs.nixlore.dev>
In-Reply-To: <381653@nixpkgs.nixlore.dev>
References: <381653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381653#pullrequestreview-2614448745
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If one of the commands provided by this package can be considered as the "main" one,
you can add `mainProgram = "foo";` in the `meta` attrs.
If not, just ignore this.
