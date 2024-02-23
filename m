From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: monado.service has an invalid ExecStart binary path
Date: Fri, 23 Feb 2024 15:07:51 +0000
Message-ID: <290899.c1961499530@nixpkgs.nixlore.dev>
In-Reply-To: <290899@nixpkgs.nixlore.dev>
References: <290899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290899#issuecomment-1961499530
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dontAddPrefix` doesn't seem to work here, as parts of the code rely on an INSTALL_PREFIX
