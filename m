From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: /run/opengl-driver/lib/gbm/dri_gbm.so not available
Date: Fri, 27 Dec 2024 08:39:36 +0000
Message-ID: <368379.c2563463801@nixpkgs.nixlore.dev>
In-Reply-To: <368379@nixpkgs.nixlore.dev>
References: <368379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368379#issuecomment-2563463801
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That file is new in Mesa 24.3, which is currently only available on unstable. Don't mix channels.
