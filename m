From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JItsi instance built and running but unexpected behaviour on runtime
Date: Thu, 27 Jun 2024 19:31:46 +0000
Message-ID: <322930.c2195521022@nixpkgs.nixlore.dev>
In-Reply-To: <322930@nixpkgs.nixlore.dev>
References: <322930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322930#issuecomment-2195521022
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, videobridge.openFirewall should probably take care of that, have you trid restarting the videobridge? is there anything interesting in the journal logs?
