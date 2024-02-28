From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 20:24:50 +0000
Message-ID: <282377.c1969857325@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1969857325
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is to allow easily adding packages that come with their own config files, like hardware specific DSP chains or effects software. The primary consumers for this I know of are Asahi and Jovian, both shipping custom DSP configurations for their target hardware. Also, this change will not affect most Pipewire users, as it generally doesn't require custom configuration, and people who do want to reconfigure it probably know what they're doing.
