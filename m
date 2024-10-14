From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix fetchFromSavannah
Date: Mon, 14 Oct 2024 15:12:14 +0000
Message-ID: <348328.c2411557469@nixpkgs.nixlore.dev>
In-Reply-To: <348328@nixpkgs.nixlore.dev>
References: <348328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348328#issuecomment-2411557469
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce any failures to download from Savannah.

For instance, `nix-build -A grub2.src --check` proceeds with the current implementation.

Could you give me an example of something that fails today that's fixed with this implementation?
