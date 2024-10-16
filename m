From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: colord hardcodes FHS paths
Date: Wed, 16 Oct 2024 20:27:01 +0000
Message-ID: <284338.c2417884498@nixpkgs.nixlore.dev>
In-Reply-To: <284338@nixpkgs.nixlore.dev>
References: <284338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284338#issuecomment-2417884498
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is any issue upstream at the moment @jottr 

The same code using hardcoded path is still present on the master branch : https://github.com/hughsie/colord/blob/main/lib/colord/cd-icc-store.c#L595

If you wish to raise one feel free to do so
