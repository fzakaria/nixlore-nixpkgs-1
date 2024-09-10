From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.75 -> 1.4.76
Date: Tue, 10 Sep 2024 20:32:52 +0000
Message-ID: <341096.c2341959706@nixpkgs.nixlore.dev>
In-Reply-To: <341096@nixpkgs.nixlore.dev>
References: <341096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341096#issuecomment-2341959706
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nix-build -A lighttpd.tests` I'm greeted with this error:

>       Failed assertions:
>       - Setting virtualisation.diskSize to `auto` is not supported by the current image build or vm runner; use an explicit size.

Is that due to 39df221e77df89edb01151ad413c251bd8d52830? Did it break a lot of VM tests?
