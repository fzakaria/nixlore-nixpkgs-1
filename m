From: "Monolitho" <Monolitho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice: bold text rendering issue due to incompatiblility with newer freetype
Date: Tue, 17 Sep 2024 00:43:47 +0000
Message-ID: <279314.c2354275080@nixpkgs.nixlore.dev>
In-Reply-To: <279314@nixpkgs.nixlore.dev>
References: <279314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279314#issuecomment-2354275080
X-GitHub-Login: Monolitho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My best guess is that in Bold cases the fallback font function will not work properly.
In regular fonts, if the system do not have a font, the system will try to display the fallback font. In bold cases however, the fallback option is absurdly bold. That makes the problem.
