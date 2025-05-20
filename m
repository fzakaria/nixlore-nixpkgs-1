From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: tidy up the boot menu
Date: Tue, 20 May 2025 16:42:19 +0000
Message-ID: <406421.c2895166170@nixpkgs.nixlore.dev>
In-Reply-To: <406421@nixpkgs.nixlore.dev>
References: <406421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406421#issuecomment-2895166170
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the first generation on screen (the latest) has specializations, you'll need to mark it as expanded (using a `+`) and adjust the config value `default_entry` accordingly. For this you'll need to check the latest generation for specializations, before the config file gets generated.
