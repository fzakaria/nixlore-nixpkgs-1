From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pipewire with gstreamerSupport = false;
Date: Sun, 21 Jul 2024 08:35:18 +0000
Message-ID: <328854.c2241528020@nixpkgs.nixlore.dev>
In-Reply-To: <328854@nixpkgs.nixlore.dev>
References: <328854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328854#issuecomment-2241528020
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the `gstreamerSupport` option, yes, because we can't realistically maintain the exponential explosion of possible flag combinations.
