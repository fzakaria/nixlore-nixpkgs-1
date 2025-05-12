From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: tidy up the boot menu
Date: Mon, 12 May 2025 16:16:29 +0000
Message-ID: <406421.c2873187546@nixpkgs.nixlore.dev>
In-Reply-To: <406421@nixpkgs.nixlore.dev>
References: <406421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406421#issuecomment-2873187546
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I prefix specialisations just in case somebody decides to name their specialisation `Default`?

It's very unlikely that is going to happen.
And even then, it should be obvious due to the order of the entries.
