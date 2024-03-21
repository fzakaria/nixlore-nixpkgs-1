From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: fix systemwide bluetooth integration
Date: Thu, 21 Mar 2024 21:43:27 +0000
Message-ID: <297806.c2013847401@nixpkgs.nixlore.dev>
In-Reply-To: <297806@nixpkgs.nixlore.dev>
References: <297806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297806#issuecomment-2013847401
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't affect the service, but logind sees different seat types for both cases, and this may be affecting bluez's seat monitoring through logind. Either way, the line added here was recommended in the upstream repo, and fixes the issue here.
