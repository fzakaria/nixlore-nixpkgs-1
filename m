From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbkvm: init at 0.1.0
Date: Sun, 29 Dec 2024 14:13:31 +0000
Message-ID: <369115.c2564738172@nixpkgs.nixlore.dev>
In-Reply-To: <369115@nixpkgs.nixlore.dev>
References: <369115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369115#issuecomment-2564738172
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: access to URI 'https://github.com/carrotIndustries/usbkvm/releases/download/v0.1.0/usbkvm-v0.1.0.tar.gz' is forbidden in restricted mode

Don't quite know why the CI is failing. I thought that GitHub URLs were allowed in the restricted eval mode, but also haven't contributed much in a while. There's plenty of other packages that use `builtins.fetchurl` with a GitHub release URL. Do you need to be a trusted user to allow this source to be fetched?
