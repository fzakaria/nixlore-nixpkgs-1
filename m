From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: black screen on nvidia with kernel 6.12
Date: Sat, 23 Nov 2024 06:36:28 +0000
Message-ID: <358262.c2495367724@nixpkgs.nixlore.dev>
In-Reply-To: <358262@nixpkgs.nixlore.dev>
References: <358262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358262#issuecomment-2495367724
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work when you use ```open=true;``` in Nvidia instead? The open kernel module is the supported one on newer drivers
