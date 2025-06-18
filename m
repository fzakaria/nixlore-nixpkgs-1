From: "allumik" <allumik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert --set to --prefix to enable custom R and Python locations
Date: Wed, 18 Jun 2025 07:44:44 +0000
Message-ID: <416671.c2983062889@nixpkgs.nixlore.dev>
In-Reply-To: <416671@nixpkgs.nixlore.dev>
References: <416671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416671#issuecomment-2983062889
X-GitHub-Login: allumik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt Thanks for the fix. Your proposed `--set-default` works. Looking at the wrapper I now realise also that `--prefix` wouldn't be the best option here. I just reverted it to `--prefix` as it was the latest working version. I think this could be closed now with #417498 

@b-rodrigues I will take a look, thanks for the recommendation!
