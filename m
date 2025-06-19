From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Thu, 19 Jun 2025 21:37:09 +0000
Message-ID: <386401.c2989185077@nixpkgs.nixlore.dev>
In-Reply-To: <386401@nixpkgs.nixlore.dev>
References: <386401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386401#issuecomment-2989185077
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing `cache.garnix.io` from `extra-substituters`: [609j1c8aaxwsys0n44vlfqyd7x2xhgzl-davinci-resolve-20.0.drv.log.gz](https://github.com/user-attachments/files/20825866/609j1c8aaxwsys0n44vlfqyd7x2xhgzl-davinci-resolve-20.0.drv.log.gz) The build doesn't fail but still I feel like `appimage-run` should be substitutable from Hydra as it's used by other packages... And the build turns into a fraction of the duration when you get rid of `libsecret`
