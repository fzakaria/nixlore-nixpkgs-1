From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.quarto: add quarto to propagatedBuildInputs
Date: Wed, 18 Oct 2023 19:49:48 +0000
Message-ID: <261896.c1769215790@nixpkgs.nixlore.dev>
In-Reply-To: <261896@nixpkgs.nixlore.dev>
References: <261896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261896#issuecomment-1769215790
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rPackages.quarto did not export the quarto library, so would be garbage collected, breaking the R Library. This PR corrects the trouble by including the library in the propagatedBuildInputs
