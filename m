From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coolercontrol: Use user-preferred nvidia package
Date: Wed, 29 May 2024 14:30:35 +0000
Message-ID: <315627.c2137562808@nixpkgs.nixlore.dev>
In-Reply-To: <315627@nixpkgs.nixlore.dev>
References: <315627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315627#issuecomment-2137562808
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed I do get the same errors when opening `nvidia-settings`, but the issue you linked doesn't seem to be relevant to that.

However, opening `nvidia-settings` logs it about 10 times and then stops. `coolercontrold` logs it every time it tries to change the fan speed. But I guess that is out of scope for this PR, so...

LGTM
