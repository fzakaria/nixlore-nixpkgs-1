From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] streamLayeredImage: add dynamic tagging of docker image
Date: Wed, 24 Jul 2024 22:28:14 +0000
Message-ID: <329425.c2249000897@nixpkgs.nixlore.dev>
In-Reply-To: <329425@nixpkgs.nixlore.dev>
References: <329425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329425#issuecomment-2249000897
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I've checked and it does what I wanted. There is no need for the name / tag of the image to be hardcoded in the wrapped config file. I've kept it there anyway as default. The file doens't seem to have been edited much since 2020 

EDIT: commits should be squashed on the eventual merge
