From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-sugar-dark: init at 1.2
Date: Tue, 26 Mar 2024 10:22:36 +0000
Message-ID: <298921.c2020045441@nixpkgs.nixlore.dev>
In-Reply-To: <298921@nixpkgs.nixlore.dev>
References: <298921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298921#issuecomment-2020045441
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it would be a nice idea to make `background` an argument that is `null` by default. However, if a path is provided you can copy the image at the path to replace the default background in the `installPhase`. I guess this is what most users would do.
