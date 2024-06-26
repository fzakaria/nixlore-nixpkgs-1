From: "arduano" <arduano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug: gpustat executate failure
Date: Wed, 26 Jun 2024 12:12:14 +0000
Message-ID: <322629.c2191536016@nixpkgs.nixlore.dev>
In-Reply-To: <322629@nixpkgs.nixlore.dev>
References: <322629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322629#issuecomment-2191536016
X-GitHub-Login: arduano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm the maintainer of gpustat and I believe this error happens when there's no nvidia driver found. Are you on an AMD GPU? I haven't implemented AMD support yet. I need to have a more graceful/descriptive error though yes.
